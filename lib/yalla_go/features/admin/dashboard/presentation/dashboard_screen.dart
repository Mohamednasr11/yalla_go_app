import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/categories/categories_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/categories/categories_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/products/products_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/products/products_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/users/users_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/users/users_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'widgets/dashboard_body_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              sl<ProductsNumberBloc>()
                ..add(const ProductsNumberEvent.getProductsNumber()),
        ),
        BlocProvider(
          create: (context) =>
              sl<CategoriesNumberBloc>()
                ..add(const CategoriesNumberEvent.getCategoriesNumber()),
        ),
        BlocProvider(
          create: (context) =>
              sl<UsersNumberBloc>()
                ..add(const UsersNumberEvent.getUsersNumber()),
        ),
      ],
      child: const DashboardBodyWidget(),
    );
  }
}
