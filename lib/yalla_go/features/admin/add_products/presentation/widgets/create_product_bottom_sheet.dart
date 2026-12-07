import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/widgets/create/category_name_text_field.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/widgets/create/create_button_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/create_product_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/CreateProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/category_dropdown_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/product_image_upload_list.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/section_label_widget.dart';

class CreateProductBottomSheet extends StatefulWidget {
  const CreateProductBottomSheet({super.key});

  @override
  State<CreateProductBottomSheet> createState() =>
      _CreateProductBottomSheetState();
}

class _CreateProductBottomSheetState extends State<CreateProductBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryIdController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _categoryIdController.dispose();
    super.dispose();
  }

  void _handleSubmit(BuildContext context) {
    final cubit = context.read<UploadImageCubit>();

    final images = cubit.imageList.where((img) => img.isNotEmpty).toList();

    if (images.length < 3) {
      ShowToast.showToastErrorTop(
        message: context.tr(AppKeys.threeImages),
        context: context,
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      context.read<CreateProductBloc>().add(
        CreateProductEvent.create(
          body: CreateProductRequestBody(
            title: _titleController.text.trim(),
            price: double.tryParse(_priceController.text) ?? 0.0,
            description: _descriptionController.text.trim(),
            imageList: images,
            categoryId: double.tryParse(_categoryIdController.text) ?? 0.0,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: context.color.backGColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            children: [
              /// Grabber
              Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      controller: scrollController,
                      children: [
                        /// Image Upload
                        SectionLabel(label: context.tr(AppKeys.addPhoto)),
                        SizedBox(height: 12.h),
                        const CustomFadeInUp(
                          duration: 500,
                          child: ProductImageUploadList(),
                        ),

                        SizedBox(height: 24.h),

                        /// Product Title
                        SectionLabel(label: context.tr(AppKeys.productTitle)),
                        SizedBox(height: 12.h),
                        CategoryNameTextField(
                          controller: _titleController,
                          hintText: context.tr(AppKeys.enterProductTitle),
                          textInputAction: TextInputAction.next,
                        ),

                        SizedBox(height: 16.h),

                        /// Description
                        SectionLabel(label: context.tr(AppKeys.description)),
                        SizedBox(height: 12.h),
                        CategoryNameTextField(
                          controller: _descriptionController,
                          hintText: context.tr(AppKeys.enterDescription),
                          textInputAction: TextInputAction.newline,
                          maxLines: 4,
                          minLines: 3,
                        ),

                        SizedBox(height: 16.h),

                        /// Category
                        SectionLabel(label: context.tr(AppKeys.categories)),
                        SizedBox(height: 12.h),
                        CategoryDropdownWidget(
                          controller: _categoryIdController,
                        ),

                        SizedBox(height: 16.h),

                        /// Price
                        SectionLabel(label: context.tr(AppKeys.price)),
                        SizedBox(height: 12.h),
                        CategoryNameTextField(
                          controller: _priceController,
                          hintText: context.tr(AppKeys.enterPrice),
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                        ),

                        SizedBox(height: 24.h),

                        /// Create Button
                        BlocConsumer<CreateProductBloc, CreateProductState>(
                          listener: (context, state) async {
                            await state.whenOrNull(
                              success: () async {
                                await context.pop();
                                if (!context.mounted) return;
                                ShowToast.showToastSuccessTop(
                                  message: context.tr(
                                    AppKeys.productCreatedSucc,
                                  ),
                                  context: context,
                                );
                              },
                              error: (message) {
                                ShowToast.showToastErrorTop(
                                  message: context.tr(
                                    AppKeys.productCreatedFail,
                                  ),
                                  context: context,
                                );
                              },
                            );
                          },
                          builder: (context, state) {
                            return state.maybeWhen(
                              loading: () => const LoadingShimmer(
                                height: 50,
                                width: double.infinity,
                              ),
                              orElse: () => CreateButton(
                                onPressed: () => _handleSubmit(context),
                                label: context.tr(AppKeys.createNewProduct),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
