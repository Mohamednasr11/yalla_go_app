import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/common/widgets/custom_network_image.dart';
import 'package:yalla_go_app/core/common/widgets/product_card.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/responsive_layout/Adaptive/responsive_grid.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/utils/image_resolver.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/screen/cart_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/screen/product_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();

  void _onSearchChanged(String query, BuildContext context) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<SearchBloc>().add(SearchEvent.searchProducts(query));
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SearchBloc>(),
      child: Scaffold(
        backgroundColor: context.color.backGColor,
        appBar: AppBar(
          backgroundColor: context.color.backGColor,
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: Text(
            context.tr(AppKeys.search).toUpperCase(),
            style: context.textStyleBold.copyWith(
              fontSize: 22.sp,
              color: context.color.textColor,
              letterSpacing: 1.5,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const CartScreen(),
                  ),
                );
              },
              icon: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  final count = state is CartLoaded ? state.count : 0;
                  return Stack(
                    children: [
                      SvgPicture.asset(
                        AppIcons.orders,
                        colorFilter: ColorFilter.mode(
                          context.color.textColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      if (count > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: BoxConstraints(
                              minWidth: 14.w,
                              minHeight: 14.w,
                            ),
                            child: Text(
                              '$count',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 8.sp,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // Search Input
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
              child: Builder(
                builder: (context) {
                  return TextFormField(
                    controller: _searchController,
                    onChanged: (value) => _onSearchChanged(value, context),
                    style: context.textStyleSmall.copyWith(
                      color: context.color.textColor,
                    ),
                    decoration: InputDecoration(
                      hintText: context.tr(AppKeys.searchForProduct),
                      hintStyle: context.textStyleSmall.copyWith(
                        color: context.color.textColor.withValues(alpha: 0.5),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: context.color.primaryLight,
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () {
                          _searchController.clear();
                          context
                              .read<SearchBloc>()
                              .add(const SearchEvent.searchProducts(''));
                        },
                      ),
                      filled: true,
                      fillColor: context.color.mainColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color:
                              context.color.borderColor?.withValues(
                                alpha: 0.5,
                              ) ??
                              Colors.grey,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color:
                              context.color.borderColor?.withValues(
                                alpha: 0.5,
                              ) ??
                              Colors.grey,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Fixed Horizontal Categories
            _buildHorizontalCategories(),

            // Results or Initial State
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  return state.when(
                    initial: (_) => _buildInitialSearchUI(context),
                    loading: (_) => ResponsiveGrid(
                      itemCount: 10,
                      itemBuilder: (context, index) =>
                          LoadingShimmer(height: 200.h, width: double.infinity),
                    ),
                    success: (products, _) => ResponsiveGrid(
                      itemCount: products.length,
                      itemBuilder: (context, index) => ProductCard(
                        product: products[index],
                        heroTag: 'search_${products[index].id}',
                      ),
                    ),
                    empty: (_) => Center(
                      child: Text(
                        context.tr(AppKeys.noResultsFound),
                        style: context.textStyleBold.copyWith(
                          color: context.color.textColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    error: (message, _) => Center(child: Text(message)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalCategories() {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, homeState) {
        return homeState.maybeWhen(
          success: (categories, _) {
            return BlocBuilder<SearchBloc, SearchState>(
              builder: (context, searchState) {
                final selectedId = searchState.selectedCategoryId;
                return Container(
                  height: 35.h,
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (context, index) => SizedBox(width: 10.w),
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final isSelected = selectedId == cat.id;
                      return GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          context.read<SearchBloc>().add(
                            SearchEvent.searchProductsByCategory(cat.id ?? ''),
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? context.color.primaryLight
                                    : context.color.primaryLight.withValues(
                                      alpha: 0.1,
                                    ),
                            borderRadius: BorderRadius.circular(25.r),
                            border: Border.all(
                              color:
                                  isSelected
                                      ? context.color.primaryLight
                                      : context.color.primaryLight.withValues(
                                        alpha: 0.3,
                                      ),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              cat.name ?? '',
                              style: context.textStyleSmall.copyWith(
                                color:
                                    isSelected
                                        ? Colors.white
                                        : context.color.textColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildInitialSearchUI(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, homeState) {
        return homeState.maybeWhen(
          success: (categories, products) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recommended For You',
                        style: context.textStyleBold.copyWith(
                          fontSize: 18.sp,
                          color: context.color.textColor,
                        ),
                      ),
                      Icon(
                        Icons.auto_awesome,
                        color: context.color.primaryLight,
                        size: 20.sp,
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length > 5 ? 5 : products.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 24.h,
                      color: context.color.textColor.withValues(alpha: 0.05),
                    ),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) => ProductDetailsScreen(
                                product: product,
                                heroTag: 'search_rec_${product.id}',
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 4.h),
                          child: Row(
                            children: [
                              CustomNetworkImage(
                                imageUrl: ImageResolver.resolve(
                                  product.image?.firstOrNull,
                                  categoryName: product.category?.name,
                                ),
                                width: 70.w,
                                height: 70.h,
                                heroTag: 'search_rec_${product.id}',
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              SizedBox(width: 16.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.title ?? '',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: context.textStyleBold.copyWith(
                                        fontSize: 15.sp,
                                        color: context.color.textColor,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      product.category?.name ?? '',
                                      style: context.textStyleSmall.copyWith(
                                        fontSize: 12.sp,
                                        color: context.color.textColor
                                            .withValues(alpha: 0.5),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      '\$${product.price}',
                                      style: context.textStyleBold.copyWith(
                                        fontSize: 14.sp,
                                        color: context.color.primaryDark,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 14.sp,
                                color: context.color.textColor.withValues(
                                  alpha: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            );
          },
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
