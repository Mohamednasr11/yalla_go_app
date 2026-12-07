import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/bloc/DeleteProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/bloc/GetAllProducts/bloc.dart';

class DeleteProduct extends StatelessWidget {
  const DeleteProduct({required this.productId, super.key});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteProductBloc, DeleteProductState>(
      listener: (context, state) {
        state.mapOrNull(
          success: (state) {
            Navigator.pop(context); // Close Dialog
            context.read<GetAllProductsBloc>().add(
                  const GetAllProductsEvent.getAllProducts(isNotLoading: false),
                );
            ShowToast.showToastSuccessTop(
              message: context.tr(AppKeys.productDeleted),
              context: context,
            );
          },
          error: (state) {
            ShowToast.showToastErrorTop(
              message: context.tr(AppKeys.error),
              context: context,
            );
          },
        );
      },
      builder: (context, state) {
        return AlertDialog(
          backgroundColor: context.color.backGColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Text(
            context.tr(AppKeys.deleteProductTitle),
            style: context.textStyleBold.copyWith(
              color: context.color.textColor,
              fontSize: 18.sp,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          content: Text(
            context.tr(AppKeys.deleteProductConfirm),
            style: context.textStyleMedium.copyWith(
              color: context.color.textColor,
              fontSize: 14.sp,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                context.tr(AppKeys.cancel),
                style: context.textStyleMedium.copyWith(
                  color: context.color.textColor,
                ),
              ),
            ),
            state.maybeWhen(
              loading: (id) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: LoadingShimmer(
                  height: 30.h,
                  width: 50.w,
                )
              ),
              orElse: () => TextButton(
                onPressed: () {
                  context.read<DeleteProductBloc>().add(
                        DeleteProductEvent.deleteProduct(productId: productId),
                      );
                },
                child: Text(
                  context.tr(AppKeys.delete),
                  style: context.textStyleBold.copyWith(
                    color: Colors.red,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
