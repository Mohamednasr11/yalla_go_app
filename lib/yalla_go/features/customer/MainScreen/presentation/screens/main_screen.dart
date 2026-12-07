import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/yalla_go/features/customer/MainScreen/presentation/widgets/bottom_nav_widget.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/screen/search_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/screen/favourite_Screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/screen/home_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/widgets/home_skeleton_loading.dart';
import 'package:yalla_go_app/yalla_go/features/customer/orders/presentation/screen/orders_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/screen/profile_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/riverpod/bottom_nav_riverpod.dart';
import 'package:yalla_go_app/yalla_go/features/customer/riverpod/state.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomNavState = ref.watch<BottomNavState>(navProvider);

    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Scaffold(body: SizedBox.shrink()),
          loading: () => const HomeSkeletonLoading(),
          error: (message) => Scaffold(body: Center(child: Text(message))),
          success: (categories, products) {
            return Scaffold(
              backgroundColor: context.color.backGColor,
              body: CustomFadeInDown(
                duration: 500,
                child: IndexedStack(
                  index: bottomNavState.index,
                  children: const <Widget>[
                    HomeScreen(),
                    SearchScreen(),
                    OrdersScreen(),
                    FavouriteScreen(),
                    ProfileScreen(),
                  ],
                ),
              ),
              bottomNavigationBar: BlocBuilder<FavouritesBloc, FavouritesState>(
                builder: (context, state) {
                  final showBadge = state.maybeWhen(
                    success: (_, count) => count > 0,
                    orElse: () => false,
                  );
                  return BottomNavWidget(
                    isLoading: bottomNavState.isLoading,
                    selectedIndex: bottomNavState.index,
                    showFavouritesBadge: showBadge,
                    onTap: (value) {
                      ref
                          .read<BottomRiverPod>(navProvider.notifier)
                          .updateIndexChange(value);
                    },
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
