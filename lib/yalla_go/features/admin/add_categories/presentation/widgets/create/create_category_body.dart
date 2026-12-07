import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/common/widgets/text_button.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/create_categories_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_state.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/category_name_text_field.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/create_button_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/image_upload.dart';

class CreateCategoryBody extends StatefulWidget {
  const CreateCategoryBody({super.key});

  @override
  State<CreateCategoryBody> createState() => _CreateCategoryBodyState();
}

class _CreateCategoryBodyState extends State<CreateCategoryBody> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _nameFocusNode = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final imageUrl = context.read<UploadImageCubit>().imageUrl;
    if (_formKey.currentState!.validate() || imageUrl.isEmpty) {
      if (imageUrl.isEmpty) {
        ShowToast.showToastErrorTop(
          context: context,
          message: context.tr(AppKeys.validPickImage),
        );
      } else {
        context.read<CreateCategoryBloc>().add(
          CreateCategoryEvent.createCategory(
            body: CreateCategoriesRequestBody(
              image: imageUrl,
              name: _nameController.text.trim(),
            ),
          ),
        );
      }
    }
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
                context.tr(AppKeys.createCategory),
                style: context.textStyleBold.copyWith(
                  fontWeight: FontWeightHelper.bold,
                  color: context.color.textColor,
                  fontSize: 24.sp,
                ),
              ),
            ),

            SizedBox(height: 24.h),

            /// Image Upload Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _SectionLabel(
                  label: context.tr(AppKeys.addPhoto),
                  style: context.textStyleMedium.copyWith(
                    fontWeight: FontWeightHelper.bold,
                    color: context.color.textColor,
                    fontSize: 16.sp,
                  ),
                ),
                BlocBuilder<UploadImageCubit, UploadImageState>(
                  builder: (context, state) {
                    final cubit = context.read<UploadImageCubit>();
                    if (cubit.imageUrl.isEmpty) return const SizedBox.shrink();
                    return CustomLinearButtonsWidget(
                      radius: BorderRadius.circular(12.r),
                      width: MediaQuery.of(context).size.width / 4,
                      height: MediaQuery.of(context).size.height / 20,
                      onPressed: cubit.removeImage,
                      child: TextWidget(
                        text: context.tr(AppKeys.remove),
                        theme: context.textStyleMedium.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeightHelper.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            SizedBox(height: 12.h),
            const ImageUploadContainer(),
            SizedBox(height: 24.h),

            /// Category Name Section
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
              onFieldSubmitted: (_) => _handleSubmit(),
            ),
            SizedBox(height: 24.h),

            /// Create Button
            BlocConsumer<CreateCategoryBloc, CreateCategoryState>(
              listener: (context, state) async {
                await state.whenOrNull(
                  success: (response) async {
                    ShowToast.showToastSuccessTop(
                      context: context,
                      message: context.tr(AppKeys.categoryCreatedSucc),
                    );
                    // لا نقرأ GetAllCategoriesAdminBloc من هنا لأنه غير موجود
                    // في نطاق الـ Bottom Sheet. إعادة تحميل القائمة تتم في
                    // get_all_category_widget.dart بعد إغلاق الـ Bottom Sheet.
                    await context.pop();
                  },
                  error: (message) {
                    ShowToast.showToastErrorTop(
                      context: context,
                      message: context.tr(message),
                    );
                  },
                );
              },
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () => const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                  orElse: () => CreateButton(
                    onPressed: _handleSubmit,
                  ),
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

/// Extracted reusable section label widget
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
