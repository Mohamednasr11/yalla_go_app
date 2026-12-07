import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/product_card.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/responsive_layout/Adaptive/responsive_grid.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/screen/all_products_screen.dart';

class LatestProductsSection extends StatelessWidget {
  const LatestProductsSection({required this.products, super.key});

  final List<GetAllProductsModel> products;

  @override
  Widget build(BuildContext context) {
    const  horizontalPadding = 16.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr(AppKeys.mostSelling),
                style: context.textStyleBold.copyWith(
                  fontSize: 18.sp,
                  color: context.color.textColor,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) =>
                          AllProductsScreen(products: products),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Text(
                      context.tr(AppKeys.viewAll),
                      style: context.textStyleSmall.copyWith(
                        color: context.color.primaryLight,
                        fontSize: 14.sp,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 12,
                      color: Color(0xFF16A34A),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        ResponsiveGrid(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length > 4 ? 4 : products.length,
          itemBuilder: (context, index) {
            return ProductCard(
              product: products[index],
              heroTag: 'home_${products[index].id}',
            );
          },
        ),
      ],
    );
  }
}
