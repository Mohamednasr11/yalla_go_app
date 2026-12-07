import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/DeleteUser/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/GetAllUsersBloc/bloc.dart';

class DeleteUserWidget extends StatelessWidget {
  const DeleteUserWidget({required this.userId, super.key});

  final String userId;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteUsersBloc, DeleteUsersState>(
      listener: (context, state) {
        state.mapOrNull(
          success: (state) {
            Navigator.pop(context); // Close Dialog
            context.read<GetAllUsersBloc>().add(
                const GetAllUsersEvent.getAllUsers());
            ShowToast.showToastSuccessTop(
              message: context.tr(AppKeys.userDeletedSucc),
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
            context.tr(AppKeys.deleteUserTitle),
            style: context.textStyleBold.copyWith(
              color: context.color.textColor,
              fontSize: 18.sp,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          content: Text(
            context.tr(AppKeys.deleteUserConfirm),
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
                child: SizedBox(
                  height: 20.h,
                  width: 20.w,
                  child: CircularProgressIndicator(
                    color: context.color.mainColor,
                    strokeWidth: 2,
                  ),
                ),
              ),
              orElse: () => TextButton(
                onPressed: () {
                  context.read<DeleteUsersBloc>().add(
                      DeleteUsersEvent.deleteUser(userId: userId),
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
