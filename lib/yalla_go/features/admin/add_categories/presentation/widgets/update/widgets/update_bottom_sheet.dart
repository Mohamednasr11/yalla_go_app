import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/widgets/text_button.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/update_category_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/UpdateCategory/update_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/category_name_text_field.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/update/widgets/update_image_widget.dart';

class UpdateBottomSheetWidget extends StatefulWidget {
  const UpdateBottomSheetWidget({
    required this.imageUrl,
    required this.categoryId,
    required this.categoryName,
    super.key,
  });

  final String imageUrl;
  final String categoryId;
  final String categoryName;

  @override
  State<UpdateBottomSheetWidget> createState() =>
      _UpdateBottomSheetWidgetState();
}

class _UpdateBottomSheetWidgetState extends State<UpdateBottomSheetWidget> {
  late final TextEditingController _updateTextFormFieldController;
  final _updateFormKey = GlobalKey<FormState>();
  final _nameFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _updateTextFormFieldController = TextEditingController(
      text: widget.categoryName,
    );
  }

  @override
  void dispose() {
    _updateTextFormFieldController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  Future<void> _handleUpdate(BuildContext context) async {
    if (!_updateFormKey.currentState!.validate()) return;

    _nameFocusNode.unfocus();

    final newImageUrl = context.read<UploadImageCubit>().imageUrl;
    final finalImageUrl = newImageUrl.isNotEmpty
        ? newImageUrl
        : widget.imageUrl;

    context.read<UpdateCategoryBloc>().add(
      UpdateCategoryEvent.updateCategory(
        body: UpdateCategoryRequestBody(
          id: widget.categoryId,
          name: _updateTextFormFieldController.text.trim(),
          image: finalImageUrl,
        ),
      ),
    );
    await context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 16.h,
        bottom: 16.h + bottomInset,
      ),
      child: Form(
        key: _updateFormKey,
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
              child: TextWidget(
                text: context.tr(AppKeys.updateCategory),
                theme: context.textStyleBold.copyWith(
                  fontWeight: FontWeightHelper.bold,
                  color: context.color.textColor,
                  fontSize: 24.sp,
                ),
              ),
            ),

            SizedBox(height: 24.h),

            /// Image label
            TextWidget(
              text: context.tr(AppKeys.updateCategoryPhoto),
              theme: context.textStyleMedium.copyWith(
                fontWeight: FontWeightHelper.bold,
                color: context.color.textColor,
                fontSize: 16.sp,
              ),
            ),

            SizedBox(height: 12.h),

            /// Image preview + edit
            UpdateImageWidget(
              imageUrl: widget.imageUrl,
            ),
            SizedBox(height: 24.h),

            /// Category Name label
            TextWidget(
              text: context.tr(AppKeys.updateCategoryName),
              theme: context.textStyleMedium.copyWith(
                fontWeight: FontWeightHelper.bold,
                color: context.color.textColor,
                fontSize: 16.sp,
              ),
            ),

            SizedBox(height: 12.h),

            CategoryNameTextField(
              controller: _updateTextFormFieldController,
              focusNode: _nameFocusNode,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _handleUpdate(context),
            ),

            SizedBox(height: 24.h),

            /// Update Button
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () => _handleUpdate(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.color.primaryLight.withValues(
                    alpha: .8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: TextWidget(
                  text: context.tr(AppKeys.updateNewCategory),
                  theme: context.textStyleBold.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeightHelper.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ),

            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}
