import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/product_card.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/responsive_layout/Adaptive/responsive_grid.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_state.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      appBar: AppBar(
        backgroundColor: context.color.backGColor,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: BlocBuilder<FavouritesBloc, FavouritesState>(
          builder: (context, state) {
            final count = state.maybeWhen(
              success: (_, count) => count,
              orElse: () => 0,
            );
            return Text(
              '${context.tr(AppKeys.favoritesCount)} ($count)',
              style: context.textStyleBold.copyWith(
                fontSize: 20.sp,
                color: context.color.textColor,
              ),
            );
          },
        ),
      ),
      body: BlocBuilder<FavouritesBloc, FavouritesState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            success: (favourites, count) {
              if (favourites.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.favorite_outline,
                        size: 100.sp,
                        color: context.color.textColor.withValues(alpha: 0.1),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'No favorites added yet',
                        style: context.textStyleBold.copyWith(
                          color: context.color.textColor.withValues(alpha: 0.3),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return ResponsiveGrid(
                padding: EdgeInsets.all(16.w),
                itemCount: favourites.length,
                itemBuilder: (context, index) {
                  final product =
                      GetAllProductsModel.fromFavourite(favourites[index]);
                  return ProductCard(
                    product: product,
                    heroTag: 'fav_${product.id}',
                  );
                },
              );
            },
            error: (message) => Center(child: Text(message)),
          );
        },
      ),
    );
  }
}
