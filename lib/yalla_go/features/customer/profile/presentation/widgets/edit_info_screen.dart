import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/category_name_text_field.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_state.dart';

class EditInfoScreen extends StatefulWidget {
  const EditInfoScreen({super.key});

  @override
  State<EditInfoScreen> createState() => _EditInfoScreenState();
}

class _EditInfoScreenState extends State<EditInfoScreen> {
  late TextEditingController nameController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final currentName = SharedPref().getString(PrefKeys.userName) ?? '';
    nameController = TextEditingController(text: currentName);
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UploadImageCubit>(),
      child: Scaffold(
        backgroundColor: context.color.backGColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: context.color.textColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr(AppKeys.editProfile),
            style: context.textStyleBold.copyWith(
              color: context.color.textColor,
              fontSize: 20.sp,
            ),
          ),
        ),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            state.whenOrNull(
              success: () {
                ShowToast.showToastSuccessTop(
                  context: context,
                  message: context.tr(AppKeys.saveChanges),
                );
                Navigator.pop(context, true);
              },
              error: (error) {
                ShowToast.showToastErrorTop(context: context, message: error);
              },
            );
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    // Avatar Picker
                    BlocBuilder<UploadImageCubit, UploadImageState>(
                      builder: (context, imageState) {
                        final cubit = context.read<UploadImageCubit>();
                        final currentAvatar =
                            SharedPref().getString(PrefKeys.userAvatar) ?? '';
                        final displayImage = cubit.imageUrl.isNotEmpty
                            ? cubit.imageUrl
                            : currentAvatar;

                        return GestureDetector(
                          onTap: cubit.uploadImage,
                          child: Stack(
                            children: [
                              Container(
                                width: 120.w,
                                height: 120.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: context.color.primaryLight.withValues(
                                    alpha: 0.1,
                                  ),
                                  border: Border.all(
                                    color: context.color.primaryLight,
                                    width: 2,
                                  ),
                                ),
                                child: ClipOval(
                                  child: displayImage.isNotEmpty
                                      ? CachedNetworkImage(
                                          imageUrl: displayImage,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              const LoadingShimmer(),
                                          errorWidget: (context, url, error) =>
                                              Icon(
                                                Icons.person,
                                                size: 60.sp,
                                                color:
                                                    context.color.primaryLight,
                                              ),
                                        )
                                      : Icon(
                                          Icons.person,
                                          size: 60.sp,
                                          color: context.color.primaryLight,
                                        ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: EdgeInsets.all(8.w),
                                  decoration: BoxDecoration(
                                    color: context.color.primaryLight,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: Colors.white,
                                    size: 20.sp,
                                  ),
                                ),
                              ),
                              if (imageState.maybeWhen(
                                loading: () => true,
                                orElse: () => false,
                              ))
                                Positioned.fill(
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      color: Colors.black26,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 32.h),

                    // Name Field
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        context.tr(AppKeys.fullName),
                        style: context.textStyleBold.copyWith(
                          fontSize: 16.sp,
                          color: context.color.textColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    CategoryNameTextField(
                      controller: nameController,
                      hintText: context.tr(AppKeys.fullName),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return context.tr(AppKeys.validName);
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 48.h),

                    // Save Button
                    state.maybeWhen(
                      loading: () =>
                          LoadingShimmer(height: 55.h, width: double.infinity),
                      orElse: () => CustomLinearButtonsWidget(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<ProfileBloc>().add(
                              ProfileEvent.updateProfile(
                                name: nameController.text.trim(),
                                imageUrl: context
                                    .read<UploadImageCubit>()
                                    .imageUrl,
                              ),
                            );
                          }
                        },
                        height: 55.h,
                        width: double.infinity,
                        child: Text(
                          context.tr(AppKeys.saveChanges),
                          style: context.textStyleBold.copyWith(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeightHelper.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
