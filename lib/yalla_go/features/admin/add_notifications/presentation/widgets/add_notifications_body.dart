import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/common/widgets/custom_text_form_field.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'model/notifications_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/'
    'presentation/NotificationsBloc/bloc.dart';

class AddNotificationScreenBody extends StatefulWidget {
  const AddNotificationScreenBody({super.key, this.notificationsModel});

  final NotificationsModel? notificationsModel;

  @override
  State<AddNotificationScreenBody> createState() =>
      _AddNotificationScreenBodyState();
}

class _AddNotificationScreenBodyState extends State<AddNotificationScreenBody> {
  late final TextEditingController titleController;
  late final TextEditingController bodyController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    titleController =
        TextEditingController(text: widget.notificationsModel?.title);
    bodyController =
        TextEditingController(text: widget.notificationsModel?.body);
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: context.color.textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.notificationsModel != null
              ? context.tr(AppKeys.edit)
              : context.tr(AppKeys.sendAnnouncement),
          style: context.textStyleBold.copyWith(
            color: context.color.textColor,
            fontSize: 18.sp,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextFormFieldWidget(
                  controller: titleController,
                  filled: true,
                  autofocus: true,
                  textInputAction: TextInputAction.next,
                  fillColour: context.color.textColor.withValues(alpha: 0.05),
                  hintText: context.tr(AppKeys.notificationTitleHint),
                  prefixIcon: Icon(
                    Icons.title,
                    color: context.color.primaryLight,
                  ),
                  keyboardType: TextInputType.text,
                  validator: (value) =>
                      value!.isEmpty ? context.tr(AppKeys.enterTitle) : null,
                ),
                SizedBox(height: 16.h),
                CustomTextFormFieldWidget(
                  controller: bodyController,
                  filled: true,
                  textInputAction: TextInputAction.newline,
                  fillColour: context.color.textColor.withValues(alpha: 0.05),
                  maxLines: 4,
                  hintText: context.tr(AppKeys.notificationBodyHint),
                  prefixIcon: Icon(
                    Icons.message,
                    color: context.color.primaryLight,
                  ),
                  keyboardType: TextInputType.multiline,
                  validator: (value) =>
                      value!.isEmpty ? context.tr(AppKeys.enterMessage) : null,
                ),
                SizedBox(height: 100.h),
                BlocConsumer<NotificationsBloc, NotificationsState>(
                  listener: (context, state) {
                    state.whenOrNull(
                      actionSuccess: (message) {
                        ShowToast.showToastSuccessTop(
                          message: context.tr(message),
                          context: context,
                        );
                        Navigator.pop(context, true);
                      },
                      error: (message) {
                        ShowToast.showToastErrorTop(
                          message: context.tr(message),
                          context: context,
                        );
                      },
                    );
                  },
                  builder: (context, state) {
                    final isLoading = state.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    );
                    return CustomLinearButtonsWidget(
                      onPressed: isLoading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                context.read<NotificationsBloc>().add(
                                      NotifSend(
                                        id: widget.notificationsModel?.id,
                                        title: titleController.text.trim(),
                                        body: bodyController.text.trim(),
                                      ),
                                    );
                              }
                            },
                      height: 55.h,
                      width: double.infinity,
                      radius: BorderRadius.circular(15.r),
                      child: isLoading
                          ? SizedBox(
                              height: 25.h,
                              width: 25.h,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              widget.notificationsModel != null
                                  ? context.tr(AppKeys.save)
                                  : context.tr(AppKeys.sendNow),
                              style: context.textStyleBold.copyWith(
                                fontSize: 18.sp,
                                color: Colors.white,
                              ),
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
    );
  }
}
