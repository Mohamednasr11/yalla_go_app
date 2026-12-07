import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/yalla_go/features/customer/MainScreen/presentation/widgets/nav_item.dart';

class BottomNavWidget extends StatelessWidget {
  const BottomNavWidget({
    required this.selectedIndex,
    required this.isLoading,
    required this.onTap,
    this.showFavouritesBadge = false,
    super.key,
  });

  final int selectedIndex;
  final bool isLoading;
  final bool showFavouritesBadge;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom + 4,
      ),
      decoration: BoxDecoration(
        color: context.color.backGColor,
        border: Border(
          top: BorderSide(
            color:
                context.color.borderColor?.withValues(alpha: 0.5) ??
                Colors.grey,
            width: 0.5,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: NavItem(
                assetPath: AppIcons.home,
                label: 'Home',
                isSelected: selectedIndex == 0,
                isLoading: isLoading,
                onTap: () => onTap(0),
              ),
            ),
            Expanded(
              child: NavItem(
                assetPath: AppIcons.search,
                label: 'Search',
                isSelected: selectedIndex == 1,
                isLoading: isLoading,
                onTap: () => onTap(1),
              ),
            ),
            Expanded(
              child: NavItem(
                assetPath: AppIcons.orders,
                label: 'Orders',
                isSelected: selectedIndex == 2,
                isLoading: isLoading,
                onTap: () => onTap(2),
              ),
            ),
            Expanded(
              child: NavItem(
                assetPath: AppIcons.heart,
                label: 'Favorites',
                isSelected: selectedIndex == 3,
                isLoading: isLoading,
                showBadge: showFavouritesBadge,
                onTap: () => onTap(3),
              ),
            ),
            Expanded(
              child: NavItem(
                assetPath: AppIcons.user,
                label: 'Profile',
                isSelected: selectedIndex == 4,
                isLoading: isLoading,
                onTap: () => onTap(4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
