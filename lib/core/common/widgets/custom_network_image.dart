import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_assets/images.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.heroTag,
    this.borderRadius,
    super.key,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String? heroTag;
  final BorderRadius? borderRadius;

  bool _isValidImageUrl(String url) {
    if (url.isEmpty) return false;
    // Check if it's a common search URL or obviously not an image
    if (url.contains('google.com/search')) return false;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isValidImageUrl(imageUrl)) {
      return _buildErrorWidget(context);
    }

    Widget image = CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => const LoadingShimmer(),
      errorWidget: (context, url, error) => _buildErrorWidget(context),
    );

    if (borderRadius != null) {
      image = ClipRRect(
        borderRadius: borderRadius!,
        child: image,
      );
    }

    if (heroTag != null) {
      return Hero(
        tag: heroTag!,
        child: image,
      );
    }

    return image;
  }

  Widget _buildErrorWidget(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.color.primaryLight.withValues(alpha: 0.1),
        borderRadius: borderRadius,
      ),
      child: Center(
        child: Image.asset(
          AppImages.bag,
          width: width != null ? width! * 0.5 : 80.w,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
