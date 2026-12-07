import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/widgets/custom_bottom_sheet.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/DeleteCategory/delete_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/UpdateCategory/update_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/content_category.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/get_all_category_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/update/widgets/update_bottom_sheet.dart';


class AddCategoriesBodyWidget extends StatefulWidget {
  const AddCategoriesBodyWidget({
    super.key,
  });

  @override
  State<AddCategoriesBodyWidget> createState() =>
      _AddCategoriesBodyWidgetState();
}

class _AddCategoriesBodyWidgetState extends State<AddCategoriesBodyWidget> {
  Future<void> _onRefresh(BuildContext context) async {
    context.read<GetAllCategoriesAdminBloc>().add(
      const GetAllCategoriesAdminEvent.getAllCategories(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: context.color.textColor,
      backgroundColor: context.color.mainColor,
      strokeWidth: 3,
      displacement: 100.h,
      triggerMode: .anywhere,
      onRefresh: () => _onRefresh(context),
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          // Header Section
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                top: 30.h,
                left: 30.w,
                right: 30.w,
                bottom: 20.h,
              ),
              child: const GetAllCategoryBody(),
            ),
          ),

          // Categories List
          BlocBuilder<GetAllCategoriesAdminBloc, GetAllCategoriesAdminState>(
            builder: (context, state) {
              return state.when(
                loading: () {
                  const itemCount = 5;
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          if (index.isOdd) return SizedBox(height: 20.h);
                          return LoadingShimmer(
                            height: 120.h,
                            width: double.infinity,
                          );
                        },
                        childCount: (itemCount * 2) - 1,
                      ),
                    ),
                  );
                },
                success: (list) {
                  if (list.isEmpty) {
                    return const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: Text('No Categories Found')),
                    );
                  }
                  final reversedList = list.reversed.toList();
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          if (index.isOdd) return SizedBox(height: 20.h);
                          final category = reversedList[index ~/ 2];

                          return ContentCategoryWidget(
                            name: category.name ?? '',
                            imageUrl: category.image ?? '',
                            categoryId: category.id ?? '',
                            onEdit: () async {
                              await CustomBottomSheet.
                              showModalBottomSheetContainer(
                                context: context,
                                widget: MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          sl<UpdateCategoryBloc>(),
                                    ),
                                    BlocProvider(
                                      create: (context) =>
                                          sl<UploadImageCubit>(),
                                    ),
                                  ],
                                  child: UpdateBottomSheetWidget(
                                    imageUrl: category.image ?? '',
                                    categoryId: category.id ?? '',
                                    categoryName: category.name ?? '',
                                  ),
                                ),
                              );
                            },
                            onDelete: () {
                              context.read<DeleteCategoryBloc>().add(
                                DeleteCategoryEvent.deleteCategory(
                                  categoryId: category.id ?? '',
                                ),
                              );
                            },
                          );
                        },
                        childCount: (reversedList.length * 2) - 1,
                      ),
                    ),
                  );
                },
                empty: () {
                  return const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: Text('No Categories Found')),
                  );
                },
                error: (error) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text(
                        '${error.toUpperCase()} : ${context.tr(AppKeys.error)}',
                        style: context.textStyleBold.copyWith(
                          color: context.color.textColor,
                          fontSize: 20.sp,
                          fontWeight: FontWeightHelper.bold,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),

          // Bottom Spacer
          SliverToBoxAdapter(
            child: SizedBox(height: 50.h),
          ),
        ],
      ),
    );
  }
}
