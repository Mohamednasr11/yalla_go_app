import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/app_bar_widget.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_banner_slider.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_categories_section.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_search_bar.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_skeleton_loading.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/latest_products_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Scaffold(body: SizedBox.shrink()),
          loading: () => const HomeSkeletonLoading(),
          error: (message) => Scaffold(body: Center(child: Text(message))),
          success: (categories, products) {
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
          },
        );
      },
    );
  }
}
