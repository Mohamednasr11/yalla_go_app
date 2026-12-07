import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/DeleteProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/GetAllProducts/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/get_all_products_body.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<GetAllProductsBloc>()
            ..add(const GetAllProductsEvent.getAllProducts(isNotLoading: true)),
        ),
        BlocProvider(
          create: (context) => sl<GetAllCategoriesAdminBloc>()
            ..add(const GetAllCategoriesAdminEvent.getAllCategories()),
        ),
        BlocProvider(
          create: (context) => sl<DeleteProductBloc>(),
        ),
      ],
      child: const GetAllProductsBody(),
    );
  }
}
