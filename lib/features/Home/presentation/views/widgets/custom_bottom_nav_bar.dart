import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruithub/core/utils/app_colors.dart';
import 'package:fruithub/core/utils/app_images.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NavItem(
              index: 0,
              currentIndex: currentIndex,
              label: 'الرئيسية',
              activeIcon: Assets.resourceImageVuesaxBoldHome,
              inactiveIcon: Assets.resourceImageVuesaxOutlineHome,
              onTap: onTap,
            ),
            _NavItem(
              index: 1,
              currentIndex: currentIndex,
              label: 'المنتجات',
              activeIcon: Assets.resourceImageVuesaxBoldProducts,
              inactiveIcon: Assets.resourceImageVuesaxOutlineProducts,
              onTap: onTap,
            ),
            _NavItem(
              index: 2,
              currentIndex: currentIndex,
              label: 'السلة',
              activeIcon: Assets.resourceImageVuesaxBoldShoppingCart,
              inactiveIcon: Assets.resourceImageVuesaxOutlineShoppingCart,
              onTap: onTap,
            ),
            _NavItem(
              index: 3,
              currentIndex: currentIndex,
              label: 'الملف',
              activeIcon: Assets.resourceImageVuesaxBoldUser,
              inactiveIcon: Assets.resourceImageVuesaxOutlineUser,
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.index,
    required this.currentIndex,
    required this.label,
    required this.activeIcon,
    required this.inactiveIcon,
    required this.onTap,
  });

  final int index;
  final int currentIndex;
  final String label;
  final String activeIcon;
  final String inactiveIcon;
  final ValueChanged<int> onTap;

  static const Color _inactiveIconColor = Color(0xFF4E5456);
  bool get isActive => index == currentIndex;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Semantics(
        label: label,
        selected: isActive,
        button: true,
        child: SizedBox(
          width: isActive ? null : 44,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: isActive ? 16 : 10,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primaryColor.withValues(alpha: 0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    isActive ? activeIcon : inactiveIcon,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isActive ? AppColors.primaryColor : _inactiveIconColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  if (isActive) ...[
                    const SizedBox(width: 6),
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                      softWrap: false,
                      style: TextStyles.bold13.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
