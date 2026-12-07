import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/custom_bottom_sheet.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/CreateNewCategory/create_category_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/add_text_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/widgets/create/create_category_widget.dart';

class GetAllCategoryBody extends StatefulWidget {
  const GetAllCategoryBody({super.key});

  @override
  State<GetAllCategoryBody> createState() => _GetAllCategoryBodyState();
}

class _GetAllCategoryBodyState extends State<GetAllCategoryBody> {
  @override
  Widget build(BuildContext context) {
    return
    /// Get All Categories Text
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          context.tr(AppKeys.allCategories),
          style: context.textStyleBold.copyWith(
            color: context.color.textColor,
            fontWeight: FontWeightHelper.bold,
            fontSize: 20.sp,
          ),
        ),

        /// Add button
        const Spacer(),
        GestureDetector(
          onTap: () async {
            await CustomBottomSheet.showModalBottomSheetContainer(
              context: context,
              widget: BlocProvider(
                create: (context) => sl<CreateCategoryBloc>(),
                child: const CreateCategoryWidget(),
              ),
            );
            if (!context.mounted) return;
            context.read<GetAllCategoriesAdminBloc>().add(
                  const GetAllCategoriesAdminEvent.getAllCategories(),
                );
          },
          child: CustomLinearButtonsWidget(
            height: 35.h,
            width: 90.w,
            radius: BorderRadius.circular(11.r),
            child: const AddText(),
          ),
        ),
      ],
    );
  }
}
