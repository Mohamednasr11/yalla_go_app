import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/image_resolver.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/customer/categories/presentation/screen/category_products_screen.dart';

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({required this.categories, super.key});

  final List<GetAllCategoriesModel> categories;

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 16.0;
    final iconSize = 60.w;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 12,
          ),
          child: Text(
            context.tr(AppKeys.browseCategories),
            style: context.textStyleBold.copyWith(
              fontSize: 18.sp,
              color: context.color.textColor,
            ),
          ),
        ),
        SizedBox(
          height: 100.h,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) => SizedBox(width: 16.w),
            itemBuilder: (context, index) {
              final category = categories[index];
              return _CategoryItem(
                category: category,
                iconSize: iconSize,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryItem extends StatefulWidget {
  const _CategoryItem({
    required this.category,
    required this.iconSize,
  });

  final GetAllCategoriesModel category;
  final double iconSize;

  @override
  State<_CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<_CategoryItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => CategoryProductsScreen(
                categoryId: widget.category.id ?? '',
                categoryName: widget.category.name ?? '',
              ),
            ),
          );
        },
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: widget.iconSize,
              height: widget.iconSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.color.surface,
                border: Border.all(
                  color: _isHovered
                      ? context.theme.colorScheme.primary
                      : context.color.borderColor!.withValues(alpha: 0.5),
                  width: _isHovered ? 2 : 1,
                ),
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: context.theme.colorScheme.primary
                              .withValues(alpha: 0.2),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ]
                    : [],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: ImageResolver.resolve(
                    widget.category.image,
                    categoryName: widget.category.name,
                  ),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const LoadingShimmer(),
                  errorWidget: (context, url, error) => Image.network(
                    'https://images.unsplash.com/photo-1555421689-491a97ff2040'
                        '?q=80&w=2070&auto=format&fit=crop',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              widget.category.name ?? '',
              style: context.textStyleSmall.copyWith(
                fontSize: 12.sp,
                fontWeight: _isHovered ? FontWeight.bold : FontWeight.normal,
                color: _isHovered
                    ? context.theme.colorScheme.primary
                    : context.color.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
