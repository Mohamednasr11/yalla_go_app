import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/widgets/custom_bottom_sheet.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/widgets/create/add_text_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/CreateProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/DeleteProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/GetAllProducts/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/bloc/UpdateProduct/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/content_products_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/create_product_bottom_sheet.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/delete_product.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/edit_product.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/'
    'presentation/widgets/sliver_loading_list.dart';

class GetAllProductsBody extends StatefulWidget {
  const GetAllProductsBody({super.key});

  @override
  State<GetAllProductsBody> createState() => _GetAllProductsBodyState();
}

class _GetAllProductsBodyState extends State<GetAllProductsBody> {
  @override
  void initState() {
    super.initState();
    context.read<GetAllProductsBloc>().add(
      const GetAllProductsEvent.getAllProducts(isNotLoading: true),
    );
  }

  Future<void> _onRefresh(BuildContext context) async {
    context.read<GetAllProductsBloc>().add(
      const GetAllProductsEvent.getAllProducts(isNotLoading: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: context.color.textColor,
      backgroundColor: context.color.mainColor,
      strokeWidth: 3,
      displacement: 100.h,
      triggerMode: RefreshIndicatorTriggerMode.anywhere,
      onRefresh: () => _onRefresh(context),
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          // Header Section
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                top: 30.h,
                left: 30.w,
                right: 30.w,
                bottom: 20.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Products Text
                  Text(
                    context.tr(AppKeys.allProducts),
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
                      await CustomBottomSheet
                          .showDraggableModalBottomSheetContainer(
                        context: context,
                        widget: MultiBlocProvider(
                          providers: [
                            BlocProvider(
                              create: (context) => sl<CreateProductBloc>(),
                            ),
                            BlocProvider(
                              create: (context) => sl<UploadImageCubit>(),
                            ),
                            BlocProvider.value(
                              value: context.read<GetAllCategoriesAdminBloc>(),
                            ),
                          ],
                          child: const CreateProductBottomSheet(),
                        ),
                      );
                      if (!context.mounted) return;
                      context.read<GetAllProductsBloc>().add(
                        const GetAllProductsEvent.getAllProducts(
                          isNotLoading: false,
                        ),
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
              ),
            ),
          ),

          // Products List
          BlocBuilder<GetAllProductsBloc, GetAllProductsState>(
            builder: (context, state) {
              return state.when(
                initial: () =>
                    const SliverToBoxAdapter(child: SizedBox.shrink()),
                loading: () {
                  return sliverLoadingList(context);
                },
                success: (products) {
                  final reversedProducts = products.reversed.toList();
                  if (products.isEmpty) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          'No Products Found',
                          style: context.textStyleBold.copyWith(
                            color: context.color.textColor,
                            fontSize: 18.sp,
                          ),
                        ),
                      ),
                    );
                  }
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    sliver: SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 15.h,
                        crossAxisSpacing: 15.w,
                        childAspectRatio: 0.6,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          return ContentProductsWidget(
                            product: reversedProducts[index],
                            onEdit: () async {
                              final getAllProductsBloc =
                                  context.read<GetAllProductsBloc>();
                              final getAllCategoriesBloc =
                                  context.read<GetAllCategoriesAdminBloc>();

                              await CustomBottomSheet
                                  .showDraggableModalBottomSheetContainer(
                                context: context,
                                widget: MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          sl<UploadImageCubit>(),
                                    ),
                                    BlocProvider(
                                      create: (context) =>
                                          sl<UpdateProductBloc>(),
                                    ),
                                    BlocProvider.value(
                                      value: getAllProductsBloc,
                                    ),
                                    BlocProvider.value(
                                      value: getAllCategoriesBloc,
                                    ),
                                  ],
                                  child: EditProduct(
                                    product: reversedProducts[index],
                                  ),
                                ),
                              );
                              if (!context.mounted) return;
                              getAllProductsBloc.add(
                                const GetAllProductsEvent.getAllProducts(
                                  isNotLoading: false,
                                ),
                              );
                            },
                            onDelete: () async {
                              final getAllProductsBloc = context
                                  .read<GetAllProductsBloc>();
                              final deleteProductBloc = context
                                  .read<DeleteProductBloc>();
                              await showDialog<void>(
                                context: context,
                                builder: (dialogContext) => MultiBlocProvider(
                                  providers: [
                                    BlocProvider.value(
                                      value: getAllProductsBloc,
                                    ),
                                    BlocProvider.value(
                                      value: deleteProductBloc,
                                    ),
                                  ],
                                  child: DeleteProduct(
                                    productId: reversedProducts[index].id!,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        childCount: products.length,
                      ),
                    ),
                  );
                },
                error: (error) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text(
                        '${error.toUpperCase()} : ${context.tr(AppKeys.error)}',
                        style: context.textStyleBold.copyWith(
                          color: context.color.textColor,
                          fontSize: 20.sp,
                          fontWeight: FontWeightHelper.bold,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),

          // Bottom Spacer
          SliverToBoxAdapter(
            child: SizedBox(height: 50.h),
          ),
        ],
      ),
    );
  }
}
