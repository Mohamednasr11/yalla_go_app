import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class CircleAvatarWidget extends StatelessWidget {
  const CircleAvatarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;

    return BlocConsumer<UploadImageCubit, UploadImageState>(
      listener: (context, state) {
        state.whenOrNull(
          success: () {
            ShowToast.showToastSuccessTop(
              message: context.tr(AppKeys.imageUploaded),
              context: context,
            );
          },
          error: (errorMessage) {
            ShowToast.showToastErrorTop(
              message: context.tr(errorMessage),
              context: context,
            );
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<UploadImageCubit>();
        final imageUrl = cubit.imageUrl;
        final isImageUploaded = imageUrl.isNotEmpty;

        return Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Avatar Container
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: myColors.inputBackground,
                  border: Border.all(color: myColors.borderColor!, width: 2),
                ),
                child: ClipOval(
                  child: state.maybeWhen(
                    loading: () =>
                        const LoadingShimmer(width: 110, height: 110),
                    orElse: () => isImageUploaded
                        ? Image.network(imageUrl, fit: BoxFit.cover)
                        : Padding(
                            padding: const EdgeInsets.all(20),
                            child: Opacity(
                              opacity: 0.3,
                              child: Icon(
                                Icons.person,
                                size: 60,
                                color: myColors.textColor,
                              ),
                            ),
                          ),
                  ),
                ),
              ),
              // Camera Action Button (Overlay)
              Positioned(
                bottom: 2,
                right: 2,
                child: GestureDetector(
                  onTap: () async {
                    await cubit.uploadImage();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: myColors.surface, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: 18,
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
