import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/utils/image_resolver.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      appBar: AppBar(
        backgroundColor: context.color.backGColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'My Cart',
          style: context.textStyleBold.copyWith(
            fontSize: 20.sp,
            color: context.color.textColor,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: context.color.textColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CartLoaded) {
            if (state.items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 100.sp,
                      color: context.color.textColor.withValues(alpha: 0.1),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Your cart is empty',
                      style: context.textStyleBold.copyWith(
                        color: context.color.textColor.withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.all(16.w),
                    itemCount: state.items.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 16.h),
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: context.color.mainColor,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Product Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12.r),
                              child: CachedNetworkImage(
                                imageUrl: ImageResolver.resolve(
                                  item.image,
                                  categoryName: item.categoryName,
                                ),
                                width: 90.w,
                                height: 90.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 16.w),
                            // Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textStyleBold.copyWith(
                                      fontSize: 15.sp,
                                      color: context.color.textColor,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    item.categoryName,
                                    style: context.textStyleSmall.copyWith(
                                      fontSize: 12.sp,
                                      color: context.color.textColor.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '\$${item.price}',
                                    style: context.textStyleBold.copyWith(
                                      fontSize: 16.sp,
                                      color: context.color.primaryLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Controls
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                  onPressed: () {
                                    context.read<CartBloc>().add(
                                      RemoveFromCart(item.id),
                                    );
                                  },
                                ),
                                SizedBox(height: 12.h),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                    vertical: 2.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: context.color.backGColor,
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _QuantityButton(
                                        icon: Icons.remove,
                                        onPressed: () {
                                          if (item.quantity > 1) {
                                            context.read<CartBloc>().add(
                                              UpdateQuantity(
                                                item.id,
                                                item.quantity - 1,
                                              ),
                                            );
                                          } else {
                                            context.read<CartBloc>().add(
                                              RemoveFromCart(item.id),
                                            );
                                          }
                                        },
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.w,
                                        ),
                                        child: Text(
                                          '${item.quantity}',
                                          style: context.textStyleBold.copyWith(
                                            fontSize: 14.sp,
                                            color: context.color.textColor,
                                          ),
                                        ),
                                      ),
                                      _QuantityButton(
                                        icon: Icons.add,
                                        onPressed: () {
                                          context.read<CartBloc>().add(
                                            UpdateQuantity(
                                              item.id,
                                              item.quantity + 1,
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: context.color.mainColor,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24.r),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Amount',
                            style: context.textStyleBold.copyWith(
                              fontSize: 16.sp,
                              color: context.color.textColor.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                          Text(
                            '\$${state.totalPrice.toStringAsFixed(2)}',
                            style: context.textStyleBold.copyWith(
                              fontSize: 22.sp,
                              color: context.color.primaryLight,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),
                      CustomLinearButtonsWidget(
                        onPressed: () {
                          // Checkout logic
                        },
                        height: 55.h,
                        width: double.infinity,
                        child: Text(
                          'Checkout',
                          style: context.textStyleBold.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: context.color.mainColor,
          borderRadius: BorderRadius.circular(6.r),
          border: Border.all(
            color: context.color.textColor.withValues(alpha: 0.1),
          ),
        ),
        child: Icon(icon, size: 16.sp, color: context.color.textColor),
      ),
    );
  }
}
