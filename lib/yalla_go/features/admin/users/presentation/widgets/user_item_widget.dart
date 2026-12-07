import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/model/get_all_users_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/DeleteUser/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/GetAllUsersBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/widgets/delete_user_widget.dart';

class UserItemWidget extends StatelessWidget {
  const UserItemWidget({required this.user, super.key});

  final GetAllUsersModel user;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: context.color.textColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.textColor.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          // Left Side: Delete Action
          GestureDetector(
            onTap: () async {
              final getAllUsersBloc = context.read<GetAllUsersBloc>();
              final deleteUsersBloc = context.read<DeleteUsersBloc>();
              await showDialog<void>(
                context: context,
                builder: (dialogContext) => MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: getAllUsersBloc),
                    BlocProvider.value(value: deleteUsersBloc),
                  ],
                  child: DeleteUserWidget(userId: user.id!),
                ),
              );
            },
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_outline_rounded,
                color: Colors.redAccent,
                size: 20.sp,
              ),
            ),
          ),

          SizedBox(width: 12.w),

          // ID Badge
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: context.color.textColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              '#${user.id}',
              style: context.textStyleMedium.copyWith(
                color: context.color.textColor.withValues(alpha: 0.5),
                fontSize: 11.sp,
                fontWeight: FontWeightHelper.bold,
              ),
            ),
          ),

          SizedBox(width: 12.w),

          // Center: User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name ?? 'Unknown',
                  style: context.textStyleBold.copyWith(
                    color: context.color.textColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeightHelper.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2.h),
                Text(
                  user.email ?? '',
                  style: context.textStyleMedium.copyWith(
                    color: context.color.textColor.withValues(alpha: 0.4),
                    fontSize: 12.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          SizedBox(width: 8.w),

          // Right Side: Avatar
          Container(
            width: 42.w,
            height: 42.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.color.textColor.withValues(alpha: 0.05),
            ),
            alignment: Alignment.center,
            child: Text(
              user.name != null && user.name!.isNotEmpty
                  ? user.name![0].toUpperCase()
                  : '?',
              style: context.textStyleBold.copyWith(
                color: context.color.textColor,
                fontSize: 16.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
