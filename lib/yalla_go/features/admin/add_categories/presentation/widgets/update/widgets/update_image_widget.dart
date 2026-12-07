import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class UpdateImageWidget extends StatelessWidget {
  const UpdateImageWidget({
    required this.imageUrl,
    super.key,
  });

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UploadImageCubit, UploadImageState>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = context.read<UploadImageCubit>();

        return state.maybeWhen(
          loading: () {
            return LoadingShimmer(
              height: 120.h,
              width: double.infinity,
            );
          },
          orElse: () {
            final displayImageUrl = cubit.imageUrl.isNotEmpty
                ? cubit.imageUrl
                : imageUrl;
            if (displayImageUrl.isNotEmpty) {
              return GestureDetector(
                onTap: cubit.uploadImage,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.network(
                        displayImageUrl,
                        height: 120.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 120.h,
                            width: double.infinity,
                            color: Colors.grey.shade600,
                            child: const Icon(
                              Icons.error_outline,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                    ),

                    // أيقونة صغيرة في الزاوية فوق الصورة تدل إنها قابلة للتعديل
                    Positioned(
                      bottom: 8.h,
                      right: 8.w,
                      child: Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: .5),
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(
                          AppIcons.camera,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                          width: 20.w,
                          height: 20.h,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return GestureDetector(
              onTap: cubit.uploadImage,
              child: Container(
                height: 120.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade600,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppIcons.camera,
                    colorFilter: ColorFilter.mode(
                      context.color.textColor.withValues(alpha: .6),
                      BlendMode.srcIn,
                    ),
                    width: 100.w,
                    height: 60.h,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
