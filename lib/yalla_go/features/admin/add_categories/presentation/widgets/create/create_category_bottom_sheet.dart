import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/create_categories_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_state.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/category_name_text_field.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/create_button_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/image_upload.dart';

class CreateCategoryBottomWidget extends StatefulWidget {
  const CreateCategoryBottomWidget({
    super.key,
  });

  @override
  State<CreateCategoryBottomWidget> createState() =>
      _CreateCategoryBottomWidgetState();
}

class _CreateCategoryBottomWidgetState
    extends State<CreateCategoryBottomWidget> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _nameFocusNode = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  void _handleSubmit(BuildContext context) {
    final imageUrl = context
        .read<UploadImageCubit>()
        .imageUrl
        .isEmpty;

    if (!(_formKey.currentState!.validate() || imageUrl)) {
      ShowToast.showToastErrorTop(
          message: context.tr(AppKeys.validPickImage), context: context);
    }else{
      context.read<CreateCategoryBloc>().add(
        CreateCategoryEvent.createCategory(
          body: CreateCategoriesRequestBody(
            image: context.read<UploadImageCubit>().imageUrl,
            name: _nameController.text.trim(),
          ),
        ),
      );

    }

    _nameFocusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery
        .viewInsetsOf(context)
        .bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 16.h,
        bottom: 16.h + bottomInset,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            /// Grabber
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),

            /// Title
            Center(
              child: Text(
                context.tr(AppKeys.edit),
                style: context.textStyleBold.copyWith(
                  fontWeight: FontWeightHelper.bold,
                  color: context.color.textColor,
                  fontSize: 24.sp,
                ),
              ),
            ),

            SizedBox(height: 24.h),

            /// Image
            _SectionLabel(
              label: context.tr(AppKeys.addPhoto),
              style: context.textStyleMedium.copyWith(
                fontWeight: FontWeightHelper.bold,
                color: context.color.textColor,
                fontSize: 16.sp,
              ),
            ),

            SizedBox(height: 12.h),

            const ImageUploadContainer(),

            SizedBox(height: 24.h),

            /// Category Name
            _SectionLabel(
              label: context.tr(AppKeys.enterCategoryName),
              style: context.textStyleMedium.copyWith(
                fontWeight: FontWeightHelper.bold,
                color: context.color.textColor,
                fontSize: 16.sp,
              ),
            ),

            SizedBox(height: 12.h),

            CategoryNameTextField(
              controller: _nameController,
              focusNode: _nameFocusNode,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (value) => _handleSubmit(context),
            ),

            SizedBox(height: 24.h),

            /// Create Button
            BlocConsumer<CreateCategoryBloc, CreateCategoryState>(
              listener: (context, state) async {
                await state.whenOrNull(
                  success: (success) async {
                    await context.pop();
                    if (!context.mounted) return;
                    ShowToast.showToastSuccessTop(
                      message: context.tr(AppKeys.categoryCreatedSucc),
                      context: context,
                    );
                  },
                  error: (message) {
                    ShowToast.showToastErrorTop(
                      message: context.tr(AppKeys.categoryCreatedFail),
                      context: context,
                    );
                  },
                );
              },
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: () {
                    return CreateButton(
                      onPressed: () => _handleSubmit(context),
                    );
                  },
                  loading: () {
                    return const LoadingShimmer();
                  },
                );
              },
            ),

            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({
    required this.label,
    this.style,
  });

  final String label;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: style,
    );
  }
}
