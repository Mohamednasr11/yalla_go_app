import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class HomeBannerSlider extends StatefulWidget {
  const HomeBannerSlider({super.key});

  @override
  State<HomeBannerSlider> createState() => _HomeBannerSliderState();
}

class _HomeBannerSliderState extends State<HomeBannerSlider> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<String> banners = [
    'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da'
        '?q=80&w=2070&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf'
        '?q=80&w=2094&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1522204523234-8729aa6e3d5f'
        '?q=80&w=2070&auto=format&fit=crop',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160.h,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: banners.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: CachedNetworkImage(
                    imageUrl: banners[index],
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const LoadingShimmer(),
                    errorWidget: (context, url, error) => ColoredBox(
                      color: context.color.primaryLight.withValues(alpha: 0.1),
                      child: Icon(Icons.broken_image,
                          color: context.color.primaryLight),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              height: 8.h,
              width: _currentIndex == index ? 24.w : 8.w,
              decoration: BoxDecoration(
                color: _currentIndex == index
                    ? context.color.primaryLight
                    : context.color.textColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
