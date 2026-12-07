import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/datasource/upload_image_datasource.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/repo/upload_image_repo.dart';
import 'package:yalla_go_app/core/app_cubit/app_cubit.dart';
import 'package:yalla_go_app/core/graph_ql/api_service.dart';
import 'package:yalla_go_app/core/graph_ql/dio_factory.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/datasource/categories_admin_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/DeleteCategory/delete_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/UpdateCategory/update_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/repos/categories_admin_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/datasource/notifications_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/repos/notifications_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/NotificationsBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/datasource/products_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/repos/products_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/bloc/CreateProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/bloc/DeleteProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/bloc/GetAllProducts/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/bloc/UpdateProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/data_source/dashboard_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/repos/dashboard_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/bloc/categories/categories_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/bloc/products/products_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/bloc/users/users_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/datasource/get_all_users_data_source.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/repos/get_all_users_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/DeleteUser/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/GetAllUsersBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/data_source/auth_data_source.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/repos/auth_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/data/datasource/cart_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/data/repos/cart_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/data/datasource/favourites_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/data/repos/favourites_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> setUpInjection() async {
  await _initCore();
  await _initAuth();
  await _initDashBoard();
  await _initAdmin();
  await _initProfile();
  await _initHome();
  await _initSearch();
  await _initFavourites();
  await _initCart();
}

Future<void> _initCart() async {
  sl..registerLazySingleton(CartDataSource.new)
  ..registerLazySingleton(() => CartRepo(sl()))
  ..registerFactory(() => CartBloc(sl()));
}

Future<void> _initFavourites() async {
  sl..registerLazySingleton(FavouritesDataSource.new)
  ..registerLazySingleton(() => FavouritesRepo(sl()))
  ..registerFactory(() => FavouritesBloc(sl()));
}

Future<void> _initSearch() async {
  sl.registerFactory(() => SearchBloc(sl()));
}

Future<void> _initHome() async {
  sl.registerFactory(() => HomeBloc(sl(), sl()));
}

Future<void> _initProfile() async {
  sl.registerLazySingleton(ProfileBloc.new);
}

Future<void> _initCore() async {
  final sharedPref = SharedPref();
  await sharedPref.instantiatePreferences();
  sl.registerLazySingleton<SharedPref>(() => sharedPref);

  final dio = DioFactory.getDio();
  final navigatorKey = GlobalKey<NavigatorState>();

  sl
    ..registerLazySingleton<ApiService>(() => ApiService(dio))
    ..registerFactory(() => AppCubit(sl<SharedPref>()))
    ..registerSingleton<GlobalKey<NavigatorState>>(navigatorKey)
    ..registerFactory(() => UploadImageCubit(sl()))
    ..registerLazySingleton(() => UploadImageRepo(sl()))
    ..registerLazySingleton(() => UploadImageDatasource(sl()));
}

Future<void> _initAuth() async {
  sl
    ..registerFactory(() => AuthBloc(sl()))
    ..registerLazySingleton(() => AuthRepo(sl()))
    ..registerLazySingleton(() => AuthDataSource(sl()));
}

Future<void> _initDashBoard() async {
  sl
    ..registerFactory(() => ProductsNumberBloc(sl()))
    ..registerFactory(() => CategoriesNumberBloc(sl()))
    ..registerFactory(() => UsersNumberBloc(sl()))
    ..registerLazySingleton(() => DashboardRepo(sl()))
    ..registerLazySingleton(() => DashboardDatasource(sl()));
}

Future<void> _initAdmin() async {
  sl
    ..registerLazySingleton(() => CategoriesAdminRepo(sl()))
    ..registerLazySingleton(() => CategoriesAdminDatasource(sl()))
    ..registerLazySingleton(() => ProductsRepo(sl()))
    ..registerLazySingleton(() => GetAllUsersRepo(sl()))

    ..registerLazySingleton(() => GetAllUsersDataSource(sl()))
    ..registerLazySingleton(() => ProductsDataSource(sl()))

    ..registerFactory(() => GetAllCategoriesAdminBloc(sl()))
    ..registerFactory(() => CreateCategoryBloc(sl()))
    ..registerFactory(() => DeleteCategoryBloc(sl()))
    ..registerFactory(() => UpdateCategoryBloc(sl()))
    ..registerFactory(() => GetAllProductsBloc(sl()))
    ..registerFactory(() => CreateProductBloc(sl()))
    ..registerFactory(() => DeleteProductBloc(sl()))
    ..registerFactory(() => UpdateProductBloc(sl()))
    ..registerFactory(() => GetAllUsersBloc(sl()))
    ..registerLazySingleton(()  => NotificationsBloc(sl()))
    ..registerLazySingleton(() => NotificationsRepo(sl()))
    ..registerLazySingleton(NotificationsDataSource.new)
    ..registerLazySingleton(() => DeleteUsersBloc(sl()));
}
