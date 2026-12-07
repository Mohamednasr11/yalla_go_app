import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/'
    'upload_image_cubit.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/DeleteCategory/delete_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/UpdateCategory/update_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/widgets/create/add_categories_body.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<GetAllCategoriesAdminBloc>()
            ..add(const GetAllCategoriesAdminEvent.getAllCategories()),
        ),
        BlocProvider(create: (context) => sl<DeleteCategoryBloc>()),
        BlocProvider(create: (context) => sl<UpdateCategoryBloc>()),
        BlocProvider(
          create: (context) => sl<UploadImageCubit>(),
        ),
      ],
      child: const AddCategoriesBodyWidget(),
    );
  }
}
