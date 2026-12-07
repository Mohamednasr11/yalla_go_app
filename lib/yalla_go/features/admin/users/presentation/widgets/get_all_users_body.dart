import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/GetAllUsersBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/widgets/user_item_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/widgets/user_item_widget.dart';

class GetAllUsersBody extends StatefulWidget {
  const GetAllUsersBody({super.key});

  @override
  State<GetAllUsersBody> createState() => _GetAllUsersBodyState();
}

class _GetAllUsersBodyState extends State<GetAllUsersBody> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isSearching = false;
  Timer? _debounce;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    setState(() {
      _isSearching = value.isNotEmpty;
      _searchQuery = value.toLowerCase();
    });

    if (value.isNotEmpty) {
      _debounce = Timer(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _isSearching = false;
          });
        }
      });
    } else {
      setState(() {
        _isSearching = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        /// Professional SliverAppBar
        SliverAppBar(
          leading: const SizedBox.shrink(),
          expandedHeight: 120.h,
          pinned: true,
          stretch: true,
          backgroundColor: context.color.mainColor,
          elevation: 0,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: EdgeInsetsDirectional.only(start: 20.w, bottom: 16.h),
            centerTitle: false,
            title: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
              ),
              child: Text(
                context.tr(AppKeys.allUsers),
                style: context.textStyleBold.copyWith(
                  color: context.color.textColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeightHelper.bold,
                ),
              ),
            ),
            background: ColoredBox(
              color: context.color.mainColor,
              child: Stack(
                children: [
                  Positioned(
                    right: -20.w,
                    top: -20.h,
                    child: Icon(
                      Icons.people_alt_outlined,
                      size: 150.sp,
                      color: context.color.textColor.withValues(alpha: 0.05),
                    ),
                  ),
                ],
              ),
            ),
            stretchModes: const [
              StretchMode.blurBackground,
              StretchMode.zoomBackground,
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 20.h),
            child: SearchBar(
              textStyle: WidgetStateProperty.all(
                context.textStyleBold.copyWith(
                  color: context.color.textColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeightHelper.medium,
                ),
              ),
              controller: _searchController,
              hintText: context.tr(AppKeys.searchForUser),
              hintStyle: WidgetStateProperty.all(
                context.textStyleMedium.copyWith(
                  color: context.color.textColor.withValues(alpha: 0.3),
                  fontSize: 14.sp,
                ),
              ),
              onChanged: _onSearchChanged,
              leading: Padding(
                padding: EdgeInsetsDirectional.only(start: 12.w),
                child: Icon(
                  Icons.search,
                  color: context.color.textColor.withValues(alpha: 0.4),
                  size: 22.sp,
                ),
              ),
              trailing: _searchQuery.isNotEmpty
                  ? [
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      ),
                    ]
                  : null,
              backgroundColor: WidgetStateProperty.all(
                context.color.textColor.withValues(alpha: 0.05),
              ),
              elevation: WidgetStateProperty.all(0),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  side: BorderSide(
                    color: context.color.textColor.withValues(alpha: 0.1),
                  ),
                ),
              ),
              constraints: BoxConstraints(minHeight: 50.h, maxHeight: 50.h),
            ),
          ),
        ),

        /// User List (Filtered Inline with Shimmer)
        BlocBuilder<GetAllUsersBloc, GetAllUsersState>(
          builder: (context, state) {
            return state.when(
              loading: () => SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => const UserItemShimmer(),
                    childCount: 8,
                  ),
                ),
              ),
              success: (usersList) {
                if (_isSearching) {
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => const UserItemShimmer(),
                        childCount: 6,
                      ),
                    ),
                  );
                }

                // Inline Real-time Filtering
                final filteredList = usersList.where((user) {
                  final name = user.name?.toLowerCase() ?? '';
                  final email = user.email?.toLowerCase() ?? '';
                  return name.contains(_searchQuery) ||
                      email.contains(_searchQuery);
                }).toList();

                if (filteredList.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text(
                        'No Users Found',
                        style: context.textStyleMedium.copyWith(
                          color: context.color.textColor,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  );
                }
                return SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return UserItemWidget(user: filteredList[index]);
                      },
                      childCount: filteredList.length,
                    ),
                  ),
                );
              },
              empty: () {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: Text('No Users Found')),
                );
              },
              search: (usersList) {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: Text('Users Found')),
                );
              },
              error: (message) => SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(
                    message,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            );
          },
        ),

        /// Bottom Spacer
        const SliverToBoxAdapter(
          child: SizedBox(height: 30),
        ),
      ],
    );
  }
}
