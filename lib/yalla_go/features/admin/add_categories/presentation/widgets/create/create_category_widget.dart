import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/create_category_body.dart';

class CreateCategoryWidget extends StatefulWidget {
  const CreateCategoryWidget({super.key});

  @override
  State<CreateCategoryWidget> createState() =>
      _CreateCategoryWidgetState();
}

class _CreateCategoryWidgetState
    extends State<CreateCategoryWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UploadImageCubit>(),
      child: const CreateCategoryBody(),
    );
  }
}
