import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/product_card.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/responsive_layout/Adaptive/responsive_grid.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({required this.products, super.key});

  final List<GetAllProductsModel> products;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      appBar: AppBar(
        backgroundColor: context.color.backGColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: context.color.textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr(AppKeys.allProducts),
          style: context.textStyleBold.copyWith(
            fontSize: 20.sp,
            color: context.color.textColor,
          ),
        ),
      ),
      body: ResponsiveGrid(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductCard(
            product: products[index],
            heroTag: 'all_${products[index].id}',
          );
        },
      ),
    );
  }
}
