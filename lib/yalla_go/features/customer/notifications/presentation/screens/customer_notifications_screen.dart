import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce/hive.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/model/notifications_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/NotificationsBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/widgets/notification_item_shimmer.dart';

class CustomerNotificationsScreen extends StatelessWidget {
  const CustomerNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomerNotificationsScreenBody();
  }
}

class CustomerNotificationsScreenBody extends StatelessWidget {
  const CustomerNotificationsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final langCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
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
          context.tr(AppKeys.notifications),
          style: context.textStyleBold.copyWith(
            color: context.color.textColor,
            fontSize: 20.sp,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Expanded(
              child: BlocBuilder<NotificationsBloc, NotificationsState>(
                buildWhen: (previous, current) => current.maybeWhen(
                  actionSuccess: (_) => false,
                  orElse: () => true,
                ),
                builder: (context, state) {
                  return state.maybeWhen(
                    loading: () => ListView.separated(
                      itemCount: 8,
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
            SizedBox(height: 20.h),
          ],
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
          'No Notifications',
          style: TextStyle(
            color: context.color.textColor.withValues(alpha: 0.5),
            fontSize: 16.sp,
          ),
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

        final unreadBox = Hive.box<String>('unread_notifications');
        final pinnedBox = Hive.box<String>('pinned_notifications');
        final isUnread = unreadBox.containsKey(notification.id);
        final isPinned = pinnedBox.values.contains(notification.id);

        return GestureDetector(
          onTap: () {
            if (isUnread) {
              context.read<NotificationsBloc>().add(
                NotifMarkAsRead(id: notification.id!),
              );
            }
          },
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: context.color.mainColor,
              borderRadius: BorderRadius.circular(15.r),
              border: Border.all(
                color:
                    context.color.borderColor?.withValues(alpha: 0.5) ??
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
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isPinned)
                  Padding(
                    padding: EdgeInsets.only(right: 8.w, top: 2.h),
                    child: Icon(
                      Icons.push_pin,
                      color: context.color.primaryDark,
                      size: 14.sp,
                    ),
                  ),
                Expanded(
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
                              color: context.color.primaryDark,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        notification.body,
                        style: context.textStyleMedium.copyWith(
                          color: context.color.textColor.withValues(alpha: 0.6),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (isUnread)
                      Container(
                        width: 10.w,
                        height: 10.w,
                        decoration: BoxDecoration(
                          color: context.color.primaryDark,
                          shape: BoxShape.circle,
                        ),
                      ),
                    PopupMenuButton<String>(
                      icon: Icon(
                        Icons.more_vert,
                        color: context.color.textColor.withValues(alpha: 0.5),
                      ),
                      onSelected: (value) {
                        final bloc = context.read<NotificationsBloc>();
                        final id = notification.id!;
                        switch (value) {
                          case 'read':
                            if (isUnread) {
                              bloc.add(NotifMarkAsRead(id: id));
                            } else {
                              bloc.add(NotifMarkAsUnread(id: id));
                            }
                          case 'pin':
                            bloc.add(NotifTogglePin(id: id));
                          case 'delete':
                            bloc.add(NotifDeleteLocal(id: id));
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'read',
                          child: Text(
                            isUnread ? 'Mark as read' : 'Mark as unread',
                          ),
                        ),
                        PopupMenuItem(
                          value: 'pin',
                          child: Text(
                            isPinned ? 'Unpin from top' : 'Pin to top',
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
