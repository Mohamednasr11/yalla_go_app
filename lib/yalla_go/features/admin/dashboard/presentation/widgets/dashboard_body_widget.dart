import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/categories/categories_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/categories/categories_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/categories/categories_state.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/products/products_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/products/products_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/products/products_state.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/users/users_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/users/users_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/users/users_state.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/'
    'dashboard_card.dart';

class DashboardBodyWidget extends StatelessWidget {
  const DashboardBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: context.color.textColor,
      edgeOffset: 40,
      strokeWidth: 3,
      backgroundColor: context.color.mainColor,
      onRefresh: () async {
        context.read<ProductsNumberBloc>().add(
          const ProductsNumberEvent.getProductsNumber(),
        );
        context.read<UsersNumberBloc>().add(
          const UsersNumberEvent.getUsersNumber(),
        );
        context.read<CategoriesNumberBloc>().add(
          const CategoriesNumberEvent.getCategoriesNumber(),
        );
      },
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        children: [
          /// Products Metric
          SizedBox(height: 40.h,),
          BlocBuilder<ProductsNumberBloc, ProductsNumberState>(
            builder: (context, state) {
              return state.when(
                loading: () => DashboardCard(
                  title: context.tr(AppKeys.products),
                  count: '',
                  icon: AppIcons.products,
                  color: context.color.primaryLight,
                  isLoading: true,
                ),
                success: (count) => DashboardCard(
                  title: context.tr(AppKeys.products),
                  count: count,
                  icon: AppIcons.products,
                  color: context.color.primaryLight,
                  isLoading: false,
                ),
                error: (error) => DashboardCard(
                  title: context.tr(AppKeys.products),
                  count: '0',
                  icon: AppIcons.products,
                  color: Colors.red,
                  isLoading: false,
                ),
              );
            },
          ),
          SizedBox(height: 16.h),

          /// Categories Metric
          BlocBuilder<CategoriesNumberBloc, CategoriesNumberState>(
            builder: (context, state) {
              return state.when(
                loading: () => DashboardCard(
                  title: context.tr(AppKeys.categories),
                  count: '',
                  icon: AppIcons.category,
                  color: context.color.primaryDark,
                  isLoading: true,
                ),
                success: (count) => DashboardCard(
                  title: context.tr(AppKeys.categories),
                  count: count,
                  icon: AppIcons.category,
                  color: context.color.primaryDark,
                  isLoading: false,
                ),
                error: (error) => DashboardCard(
                  title: context.tr(AppKeys.categories),
                  count: '0',
                  icon: AppIcons.category,
                  color: Colors.red,
                  isLoading: false,
                ),
              );
            },
          ),
          SizedBox(height: 16.h),

          /// Users Metric
          BlocBuilder<UsersNumberBloc, UsersNumberState>(
            builder: (context, state) {
              return state.when(
                loading: () => DashboardCard(
                  title: context.tr(AppKeys.users),
                  count: '',
                  icon: AppIcons.users,
                  color: context.color.primaryLight,
                  isLoading: true,
                ),
                success: (count) => DashboardCard(
                  title: context.tr(AppKeys.users),
                  count: count,
                  icon: AppIcons.users,
                  color: context.color.primaryLight,
                  isLoading: false,
                ),
                error: (error) => DashboardCard(
                  title: context.tr(AppKeys.users),
                  count: '0',
                  icon: AppIcons.users,
                  color: Colors.red,
                  isLoading: false,
                ),
              );
            },
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
