import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/app_bar_widget.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_banner_slider.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_categories_section.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_search_bar.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/latest_products_section.dart';

class HomeMobile extends StatelessWidget {
  const HomeMobile({
    required this.categories,
    required this.products,
    super.key,
  });

  final List<GetAllCategoriesModel> categories;
  final List<GetAllProductsModel> products;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: AppBarWidget()),
            const SliverToBoxAdapter(child: HomeSearchBar()),
            SliverToBoxAdapter(child: SizedBox(height: 12.h)),
            SliverList(
              delegate: SliverChildListDelegate([
                const HomeBannerSlider(),
                HomeCategoriesSection(categories: categories),
                LatestProductsSection(products: products),
                SizedBox(height: 100.h), // Bottom nav space
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
