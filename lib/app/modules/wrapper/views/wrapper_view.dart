import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:test_ietech/app/constants/colors.dart';
import 'package:test_ietech/app/modules/dashboard/views/dashboard_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_ietech/app/modules/orders/views/orders_view.dart';

import '../controllers/wrapper_controller.dart';

class WrapperView extends GetView<WrapperController> {
  const WrapperView({super.key});

  static const _activeColor = AppColors.signupAccentRed;
  static const _inactiveColor = AppColors.navIcon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.signupBackground,
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            _TabPlaceholder(title: 'Explore'),
            DashboardView(),
            OrdersView(),
            _TabPlaceholder(title: 'Messages'),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => _BottomNavBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.setIndex,
        ),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      shadowColor: Colors.black26,
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                index: 0,
                icon: Icons.map_outlined,
                label: 'Explore',
                selected: currentIndex == 0,
                onTap: onTap,
                
              ),
              _NavItem(
                index: 1,
                icon: Icons.home_rounded,
                label: 'Home',
                selected: currentIndex == 1,
                onTap: onTap,
              ),
              _NavItem(
                index: 2,
                icon: Icons.shopping_basket_outlined,
                label: 'Orders',
                selected: currentIndex == 2,
                onTap: onTap,
              ),
              _NavItem(
                index: 3,
                icon: Icons.chat_bubble_outline_outlined,
                label: 'Messages',
                selected: currentIndex == 3,
                onTap: onTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.index,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final int index;
  final IconData icon;
  final String label;
  final bool selected;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? WrapperView._activeColor : WrapperView._inactiveColor;

    return InkWell(
      onTap: () => onTap(index),
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24.sp, color: color),
            SizedBox(height: 4.h),
            Text(
              label,
              style: GoogleFonts.lato(
                fontSize: 11.sp,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabPlaceholder extends StatelessWidget {
  const _TabPlaceholder({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.signupBackground,
      child: Center(
        child: Text(
          title,
          style: GoogleFonts.lato(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.signupMuted,
          ),
        ),
      ),
    );
  }
}
