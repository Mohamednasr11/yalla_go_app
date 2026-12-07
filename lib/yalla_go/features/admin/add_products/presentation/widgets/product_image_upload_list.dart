import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class ProductImageUploadList extends StatelessWidget {
  const ProductImageUploadList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UploadImageCubit, UploadImageState>(
      listener: (context, state) {
        state.whenOrNull(
          success: () {
            ShowToast.showToastSuccessTop(
              message: context.tr(AppKeys.imageUploaded),
              context: context,
            );
          },
          error: (error) {
            ShowToast.showToastErrorTop(
              message: error,
              context: context,
            );
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<UploadImageCubit>();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(3, (index) {
            final imageUrl = cubit.imageList[index];
            final isLoading = state.maybeWhen(
              loadingList: (id) => id == index,
              orElse: () => false,
            );

            return GestureDetector(
              onTap: () => cubit.uploadImageWithList(indexId: index),
              child: Container(
                height: 90.h,
                width: 100.w,
                decoration: BoxDecoration(
                  color: context.color.mainColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: context.color.textColor.withValues(alpha: 0.3),
                  ),
                ),
                child: isLoading
                    ? const LoadingShimmer()
                    : imageUrl.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Center(
                            child: SvgPicture.asset(
                              AppIcons.camera,
                              colorFilter: ColorFilter.mode(
                                context.color.textColor.withValues(alpha: 0.6),
                                BlendMode.srcIn,
                              ),
                              width: 30.w,
                              height: 30.h,
                            ),
                          ),
              ),
            );
          }),
        );
      },
    );
  }
}
