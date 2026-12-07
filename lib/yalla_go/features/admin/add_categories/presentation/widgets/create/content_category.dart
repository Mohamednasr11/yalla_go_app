import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/DeleteCategory/delete_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/CommonWidgets/glass_buttons.dart';

class ContentCategoryWidget extends StatefulWidget {
  const ContentCategoryWidget({
    required this.name,
    required this.imageUrl,
    required this.categoryId,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final String name;
  final String imageUrl;
  final String categoryId;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  State<ContentCategoryWidget> createState() => _ContentCategoryWidgetState();
}

class _ContentCategoryWidgetState extends State<ContentCategoryWidget> {
  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: context.color.backGColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Text(
            context.tr(AppKeys.deleteCategoryTitle),
            style: context.textStyleBold.copyWith(
              color: context.color.textColor,
              fontSize: 18.sp,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          content: Text(
            context.tr(AppKeys.deleteCategoryConfirm),
            style: context.textStyleMedium.copyWith(
              color: context.color.textColor,
              fontSize: 14.sp,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(
                context.tr(AppKeys.cancel),
                style: context.textStyleMedium.copyWith(
                  color: context.color.textColor,
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                context.tr(AppKeys.delete),
                style: context.textStyleBold.copyWith(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
    if (confirmed ?? false) {
      widget.onDelete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomFadeInRight(
      duration: 400,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.h),
        decoration: BoxDecoration(
          color: context.color.backGColor,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: context.color.primaryLight.withValues(alpha: 0.1),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: context.color.primaryLight.withValues(alpha: .06),
              blurRadius: 20,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24.r),
          child: Material(
            color: Colors.transparent,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Container(
                    width: 85.w,
                    height: 85.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.color.mainColor.withValues(alpha: 0.1),
                      border: Border.all(
                        color: context.color.mainColor.withValues(alpha: 0.3),
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        widget.imageUrl,
                        width: 85.w,
                        height: 85.w,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const LoadingShimmer(
                            height: 85,
                            width: 85,
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return ColoredBox(
                            color: context.color.mainColor.withValues(
                              alpha: 0.1,
                            ),
                            child: const Icon(
                              Icons.error,
                              color: Colors.red,
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  SizedBox(width: 18.w),

                  // Content Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Name with Badge
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: context.color.mainColor.
                            withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: context.color.mainColor.withValues(
                                alpha: 0.2,
                              ),
                            ),
                          ),
                          child: Text(
                            widget.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textStyleBold.copyWith(
                              fontSize: 16.sp,
                              fontWeight: FontWeightHelper.bold,
                              color: context.color.textColor,
                            ),
                          ),
                        ),

                        SizedBox(height: 14.h),

                        // Action Buttons Row
                        Row(
                          children: [
                            // Edit Button
                            Expanded(
                              child: GlassButton(
                                label: context.tr(AppKeys.edit),
                                icon: Icons.edit_rounded,
                                color: context.color.primaryLight,
                                onPressed: widget.onEdit,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            // Delete Button
                            BlocConsumer<
                              DeleteCategoryBloc,
                              DeleteCategoryState
                            >(
                              listener: (context, state) {
                                state.maybeWhen(
                                  success: () {
                                    context.read<GetAllCategoriesAdminBloc>()
                                        .add(
                                      const GetAllCategoriesAdminEvent.
                                      getAllCategories(),
                                    );
                                    ShowToast.showToastSuccessTop(
                                      message: context.tr(
                                        AppKeys.categoryDeleted,
                                      ),
                                      context: context,
                                    );
                                  },
                                  error: (message) {
                                    ShowToast.showToastErrorTop(
                                      message: message,
                                      context: context,
                                    );
                                  },
                                  orElse: () {},
                                );
                              },
                              builder: (context, state) {
                                final isDeleting = state.maybeWhen(
                                  loading: (id) => id == widget.categoryId,
                                  orElse: () => false,
                                );
                                if (isDeleting) {
                                  return const Expanded(
                                    child: LoadingShimmer(
                                      height: 38,
                                      width: double.infinity,
                                    ),
                                  );
                                }
                                return Expanded(
                                  child: GlassButton(
                                    label: context.tr(AppKeys.delete),
                                    icon: Icons.delete_rounded,
                                    color: Colors.red,
                                    onPressed: () => _confirmDelete(context),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
