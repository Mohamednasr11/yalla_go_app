import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/common/widgets/custom_network_image.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/image_resolver.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/domain/entities/cart_item_entity.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/domain/entities/favourite_entity.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_state.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({required this.product, this.heroTag, super.key});

  final GetAllProductsModel product;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      body: CustomScrollView(
        slivers: [
          // Header with Hero Image
          SliverAppBar(
            expandedHeight: 400.h,
            pinned: true,
            backgroundColor: context.color.backGColor,
            leading: IconButton(
              icon: CircleAvatar(
                backgroundColor: Colors.white24,
                child: Icon(Icons.adaptive.arrow_back,
                    color: context.color.textColor, size: 18.sp),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: CustomNetworkImage(
                imageUrl: ImageResolver.resolve(
                  (product.image != null && product.image!.isNotEmpty)
                      ? product.image![0]
                      : null,
                  categoryName: product.category?.name,
                ),
                heroTag: heroTag ?? 'product_${product.id}',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: FadeInUp(
              duration: const Duration(milliseconds: 500),
              child: Padding(
                padding: EdgeInsetsDirectional.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.category?.name?.toUpperCase() ?? '',
                      style: context.textStyleBold.copyWith(
                        color: context.color.primaryLight,
                        fontSize: 14.sp,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            product.title ?? '',
                            style: context.textStyleBold.copyWith(
                              fontSize: 28.sp,
                              color: context.color.textColor,
                              height: 1.2,
                            ),
                          ),
                        ),
                        _buildRatingBadge(context),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      '\$${product.price} USD',
                      style: context.textStyleBold.copyWith(
                        fontSize: 24.sp,
                        color: context.color.primaryLight,
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Features
                    _buildFeatureRow(context, Icons.check_circle,
                        context.tr(AppKeys.inStock), Colors.green),
                    _buildFeatureRow(
                        context,
                        Icons.local_shipping,
                        context.tr(AppKeys.freeDelivery),
                        context.color.textColor.withValues(alpha: 0.6)),
                    _buildFeatureRow(
                        context,
                        Icons.store,
                        context.tr(AppKeys.availableInStore),
                        context.color.textColor.withValues(alpha: 0.6)),

                    SizedBox(height: 40.h),
                    Text(
                      context.tr(AppKeys.description),
                      style: context.textStyleBold.copyWith(
                        fontSize: 20.sp,
                        color: context.color.textColor,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      product.description ?? '',
                      style: context.textStyleSmall.copyWith(
                        color: context.color.textColor.withValues(alpha: 0.8),
                        fontSize: 16.sp,
                        height: 1.7,
                      ),
                    ),
                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomActions(context),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.w),
      color: context.color.backGColor,
      child: Row(
        children: [
          BlocBuilder<FavouritesBloc, FavouritesState>(
            builder: (context, state) {
              final isFav = state.maybeWhen(
                success: (list, _) => list.any((e) => e.id == product.id),
                orElse: () => false,
              );
              return GestureDetector(
                onTap: () {
                  context.read<FavouritesBloc>().add(
                        FavouritesEvent.toggleFavourite(
                          FavouriteEntity.fromProduct(product),
                        ),
                      );
                },
                child: Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: context.color.textColor.withValues(alpha: 0.1)),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : context.color.textColor,
                  ),
                ),
              );
            },
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: CustomLinearButtonsWidget(
              onPressed: () {
                context.read<CartBloc>().add(
                      AddToCart(CartItemEntity.fromProduct(product)),
                    );
                context.showSnackBar('${product.title} added to cart');
              },
              height: 55.h,
              width: double.infinity,
              child: Text(
                context.tr(AppKeys.addToCart),
                style: context.textStyleBold.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(
      BuildContext context, IconData icon, String label, Color color) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: color),
          SizedBox(width: 8.w),
          Text(
            label,
            style:
                context.textStyleSmall.copyWith(color: color, fontSize: 13.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: context.color.primaryLight.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Icon(Icons.star, color: context.color.primaryLight, size: 18),
          SizedBox(width: 4.w),
          Text(
            '4.8',
            style: context.textStyleBold.copyWith(
              fontSize: 14.sp,
              color: context.color.textColor,
            ),
          ),
        ],
      ),
    );
  }
}
