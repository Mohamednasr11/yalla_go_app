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

class ImageUploadContainer extends StatelessWidget {
  const ImageUploadContainer({super.key});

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
          removeImage: (imageUrl) {
            ShowToast.showToastSuccessTop(
              message: context.tr(AppKeys.imageRemoved),
              context: context,
            );
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<UploadImageCubit>();

        return GestureDetector(
          onTap: cubit.uploadImage,
          child: Container(
            height: 120.h,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: context.color.mainColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: context.color.textColor.withValues(alpha: 0.3),
              ),
            ),
            child: state.maybeWhen(
              removeImage: (_) => _buildPlaceholder(context),
              loading: () => LoadingShimmer(
                height: 120.h,
                width: double.infinity,
              ),
              orElse: () {
                if (cubit.imageUrl.isNotEmpty) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      image: DecorationImage(
                        image: NetworkImage(cubit.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                } else {
                  return _buildPlaceholder(context);
                }
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Center(
      child: SvgPicture.asset(
        AppIcons.camera,
        colorFilter: ColorFilter.mode(
          context.color.textColor.withValues(alpha: .6),
          BlendMode.srcIn,
        ),
        width: 100.w,
        height: 60.h,
      ),
    );
  }
}
