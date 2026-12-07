import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/widgets/CommonWidgets/actions_button.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'model/notifications_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/'
    'presentation/NotificationsBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/'
    'presentation/widgets/notification_item_shimmer.dart';


class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationsScreenBody();
  }
}

class NotificationsScreenBody extends StatelessWidget {
  const NotificationsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final langCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocListener<NotificationsBloc, NotificationsState>(
        listener: (context, state) {
          state.maybeWhen(
            actionSuccess: (message) => ShowToast.showToastSuccessTop(
              message: context.tr(message),
              context: context,
            ),
            error: (message) => ShowToast.showToastErrorTop(
              message: context.tr(message),
              context: context,
            ),
            orElse: () {},
          );
        },
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr(AppKeys.allNotifications),
                    style: context.textStyleBold.copyWith(
                      color: context.color.textColor,
                      fontSize: 22.sp,
                    ),
                  ),
                  CustomLinearButtonsWidget(
                    onPressed: () async {
                      await Navigator.pushNamed(
                        context,
                        AppRoutes.addNotification,
                      );
                    },
                    height: 35.h,
                    width: 120.w,
                    radius: BorderRadius.circular(10.r),
                    child: Text(
                      context.tr(AppKeys.addNotification),
                      style: context.textStyleBold.copyWith(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: BlocBuilder<NotificationsBloc, NotificationsState>(
                  buildWhen: (previous, current) => current.maybeWhen(
                    actionSuccess: (_) => false,
                    orElse: () => true,
                  ),
                  builder: (context, state) {
                    return state.maybeWhen(
                      loading: () => ListView.separated(
                        itemCount: 6,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 12.h),
                        itemBuilder: (context, index) =>
                            const NotificationItemShimmer(),
                      ),
                      success: (list) =>
                          _buildNotificationsList(context, list, langCode),
                      orElse: () => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationsList(
    BuildContext context,
    List<NotificationsModel> list,
    String langCode,
  ) {
    if (list.isEmpty) {
      return Center(
        child: Text(
          'No Notifications Sent Yet',
          style: TextStyle(color: context.color.textColor, fontSize: 16.sp),
        ),
      );
    }
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (context, index) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        final notification = list[index];
        final notificationTime = notification.createdAt.toLocal();
        final now = DateTime.now();
        final effectiveTime = notificationTime.isAfter(now)
            ? now
            : notificationTime;

        var timeAgo = timeago.format(
          effectiveTime,
          locale: '${langCode}_short',
        );
        timeAgo = timeAgo.replaceAll('-', '').replaceAll('~', '').trim();

        return Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: context.color.mainColor,
            borderRadius: BorderRadius.circular(15.r),
            border: Border.all(
              color:
                  context.color.borderColor?.withValues(alpha: 0.3) ??
                  Colors.grey.withValues(alpha: 0.3),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: context.isDarkTheme ? 0.2 : 0.05,
                ),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      notification.title,
                      style: context.textStyleBold.copyWith(
                        color: context.color.textColor,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                  Text(
                    timeAgo,
                    style: context.textStyleMedium.copyWith(
                      fontWeight: FontWeightHelper.medium,
                      color: context.color.primaryLight,
                      fontSize: 11.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              Text(
                notification.body,
                style: context.textStyleMedium.copyWith(
                  color: context.color.textColor.withValues(alpha: 0.6),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 12.h),
              Divider(color: context.color.primaryLight.withValues(alpha: 0.1)),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ModernActionButtonWidget(
                    icon: Icons.send_rounded,
                    color: context.color.primaryDark,
                    onPressed: () {
                      context.read<NotificationsBloc>().add(
                        NotifResend(
                          notification: notification,
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 8.w),
                  ModernActionButtonWidget(
                    icon: Icons.edit_rounded,
                    color: Colors.orangeAccent,
                    onPressed: () async {
                      await Navigator.pushNamed(
                        context,
                        AppRoutes.addNotification,
                        arguments: notification,
                      );
                    },
                  ),
                  SizedBox(width: 8.w),
                  ModernActionButtonWidget(
                    icon: Icons.delete_rounded,
                    color: Colors.redAccent,
                    onPressed: () async {
                      await _showDeleteDialog(context, notification.id!);
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showDeleteDialog(BuildContext context, String id) async {
    await showDialog<dynamic>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: context.color.backGColor,
        title: Text(
          context.tr(AppKeys.deleteNotificationTitle),
          style: context.textStyleBold.copyWith(color: context.color.textColor),
        ),
        content: Text(
          context.tr(AppKeys.deleteNotificationConfirm),
          style: context.textStyleMedium.copyWith(
            color: context.color.textColor.withValues(alpha: 0.7),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              context.tr(AppKeys.cancel),
              style: context.textStyleMedium.copyWith(
                color: context.color.textColor,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              context.read<NotificationsBloc>().add(
                    NotifDeleteFromFirestore(id: id),
                  );
              Navigator.pop(dialogContext);
            },
            child: Text(
              context.tr(AppKeys.delete),
              style: context.textStyleBold.copyWith(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
  }
}
