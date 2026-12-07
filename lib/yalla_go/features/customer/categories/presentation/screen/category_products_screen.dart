import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/product_card.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/responsive_layout/Adaptive/responsive_grid.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_state.dart';

class CategoryProductsScreen extends StatelessWidget {
  const CategoryProductsScreen({
    required this.categoryId,
    required this.categoryName,
    super.key,
  });

  final String categoryId;
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SearchBloc>()
        ..add(SearchEvent.searchProductsByCategory(categoryId)),
      child: Scaffold(
        backgroundColor: context.color.backGColor,
        appBar: AppBar(
          backgroundColor: context.color.backGColor,
          elevation: 0,
          leading: IconButton(
            icon:
                Icon(Icons.adaptive.arrow_back, color: context.color.textColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            categoryName,
            style: context.textStyleBold.copyWith(
              fontSize: 20.sp,
              color: context.color.textColor,
            ),
          ),
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            return state.when(
              initial: (_) => const SizedBox.shrink(),
              loading: (_) => ResponsiveGrid(
                itemCount: 10,
                padding: EdgeInsetsDirectional.all(16.w),
                itemBuilder: (context, index) => LoadingShimmer(
                  height: 200.h,
                  width: double.infinity,
                ),
              ),
              success: (products, _) => ResponsiveGrid(
                itemCount: products.length,
                padding: EdgeInsetsDirectional.all(16.w),
                itemBuilder: (context, index) => ProductCard(
                  product: products[index],
                  heroTag: 'category_${products[index].id}',
                ),
              ),
              empty: (_) => Center(
                child: Text(
                  context.tr(AppKeys.noResultsFound),
                  style: context.textStyleBold,
                ),
              ),
              error: (message, _) => Center(child: Text(message)),
            );
          },
        ),
      ),
    );
  }
}
