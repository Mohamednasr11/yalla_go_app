import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/image_error.dart';
import 'package:yalla_go_app/core/styles/font/font_weights_helper.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/widgets/edit_delete_buttons.dart';

class ContentProductsWidget extends StatefulWidget {
  const ContentProductsWidget({
    required this.product,
    super.key,
    this.onEdit,
    this.onDelete,
  });

  final GetAllProductsModel product;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  State<ContentProductsWidget> createState() => _ContentProductsWidgetState();
}

class _ContentProductsWidgetState extends State<ContentProductsWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  bool _isExpanded = false;
  final imageError =
      'https://static.vecteezy.com/system/resources/thumbnails/023/009/485/'
      'small_2x/abstract-animal-owl-portrait-with-colorful-double-exposure-'
      'paint-with-generative-ai-free-photo.jpeg';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _toggleActions() async {
    setState(() {
      _isExpanded = !_isExpanded;
    });
    if (_isExpanded) {
      await _controller.forward();
    } else {
      await _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.color.mainColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.borderColor?.withValues(alpha: 0.2) ??
              Colors.transparent,
        ),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withValues(alpha: context.isDarkTheme ? .2 : .05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(16.r)),
                  child: CachedNetworkImage(
                    imageUrl: widget.product.image != null &&
                            widget.product.image!.isNotEmpty
                        ? widget.product.image![0].imageProductFormate()
                        : imageError,
                    height: double.infinity,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const LoadingShimmer(),
                    errorWidget: (context, url, error) => CachedNetworkImage(
                      imageUrl: imageError.imageProductFormate(),
                      height: double.infinity,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Overlay when expanded
                if (_isExpanded)
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: _toggleActions,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(16.r)),
                        ),
                      ),
                    ),
                  ),
                // Action Menu on Top Right
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: _toggleActions,
                        child: AnimatedBuilder(
                          animation: _expandAnimation,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: _expandAnimation.value * pi / 2,
                              child: Container(
                                padding: EdgeInsets.all(4.w),
                                decoration: BoxDecoration(
                                  color: context.color.mainColor,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: .2),
                                      blurRadius: 4,
                                    )
                                  ]
                                ),
                                child: Icon(
                                  Icons.more_vert,
                                  size: 16.sp,
                                  color: context.color.textColor,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizeTransition(
                        sizeFactor: _expandAnimation,
                        child: FadeTransition(
                          opacity: _expandAnimation,
                          child: Column(
                            children: [
                              SizedBox(height: 8.h),
                              buildActionButton(
                                icon: Icons.edit,
                                color: context.color.primaryLight,
                                onTap: () async {
                                  await _toggleActions();
                                  widget.onEdit?.call();
                                },
                              ),
                              SizedBox(height: 8.h),
                              buildActionButton(
                                icon: Icons.delete,
                                color: Colors.red,
                                onTap: () async {
                                  await _toggleActions();
                                  widget.onDelete?.call();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Content Section
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.product.title ?? 'No Title',
                        style: context.textStyleBold.copyWith(
                          fontSize: 13.sp,
                          color: context.color.textColor,
                          fontWeight: FontWeightsHelper.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        widget.product.category?.name ?? 'No Category',
                        style: context.textStyleMedium.copyWith(
                          fontSize: 10.sp,
                          color: context.color.textColor.withValues(alpha: 0.6),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        children: [
                          Text(
                            '\$${widget.product.price ?? 0}',
                            style: context.textStyleBold.copyWith(
                              fontSize: 14.sp,
                              fontWeight: FontWeightsHelper.bold,
                              color: context.color.primaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
