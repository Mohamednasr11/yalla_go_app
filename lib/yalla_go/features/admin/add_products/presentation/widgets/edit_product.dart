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
    'models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/update_product_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/UpdateProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/product_image_upload_list.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/section_label_widget.dart';

class EditProduct extends StatefulWidget {
  const EditProduct({required this.product, super.key});

  final GetAllProductsModel product;

  @override
  State<EditProduct> createState() => _EditProductState();
}

class _EditProductState extends State<EditProduct> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.product.title);
    _priceController = TextEditingController(
      text: widget.product.price.toString(),
    );

    // Initialize images in UploadImageCubit
    final cubit = context.read<UploadImageCubit>();
    if (widget.product.image != null) {
      for (var i = 0; i < cubit.imageList.length; i++) {
        if (i < widget.product.image!.length) {
          cubit.imageList[i] = widget.product.image![i];
        } else {
          cubit.imageList[i] = '';
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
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
      context.read<UpdateProductBloc>().add(
        UpdateProductEvent.updateProduct(
          body: UpdateProductRequestBody(
            id: widget.product.id!,
            title: _titleController.text.trim(),
            price: double.tryParse(_priceController.text) ?? 0.0,
            images: images,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: context.color.borderColor,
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
                        SectionLabel(
                          label: context.tr(AppKeys.updateCategoryPhoto),
                        ),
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

                        /// Update Button
                        BlocConsumer<UpdateProductBloc, UpdateProductState>(
                          listener: (context, state) {
                            state.whenOrNull(
                              success: () {
                                Navigator.pop(context);
                                ShowToast.showToastSuccessTop(
                                  message: context.tr(
                                    AppKeys.productUpdatedSucc,
                                  ),
                                  context: context,
                                );
                              },
                              error: (message) {
                                ShowToast.showToastErrorTop(
                                  message: context.tr(
                                    AppKeys.productUpdatedFail,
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
                                label: context.tr(AppKeys.updateCategory),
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
