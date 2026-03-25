import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:test_ietech/app/constants/colors.dart';
import 'package:test_ietech/app/constants/images.dart';
import 'package:test_ietech/app/widgets/apptext.dart';
import 'package:test_ietech/app/widgets/space.dart';

import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.signupBackground,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              vSpace(30),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
                child: _DashboardHeader(controller: controller),
              ),
              vSpace(16),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
                child: _SearchField(controller: controller),
              ),
              vSpace(10),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
                child: _PromoBanner(),
              ),
              vSpace(24),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
                child: LaoMnTitleText(
                  'Categories',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  maxLines: 1,
                ),
              ),
              vSpace(12),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
                child: SizedBox(
                  height: 96.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: controller.categories.length,
                    separatorBuilder: (context, i) => SizedBox(width: 12.w),
                    itemBuilder: (context, index) {
                      final item = controller.categories[index];
                      return _CategoryChip(item: item);
                    },
                  ),
                ),
              ),
              vSpace(20),
              Container(
                decoration: BoxDecoration(color: Colors.white),
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                     padding: EdgeInsets.fromLTRB(5.w, 0, 5.w, 0),
                      child: LaoMnTitleText(
                        'Providers near me',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        maxLines: 1,
                      ),
                    ),
                    vSpace(12),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.providers.length,
                      separatorBuilder: (context, i) => Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.borderColor,
                      ),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
                          child: _ProviderTile(
                            item: controller.providers[index],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.controller});

  final DashboardController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 18.sp,
                  color: AppColors.iconColor,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Obx(
                    () => Text(
                      controller.locationText.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.lato(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 46.w,
              height: 46.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.signupAccentRed,
                  width: 2.5,
                ),
              ),
            ),
            CircleAvatar(
              radius: 18.r,
              backgroundColor: AppColors.headerColor,
              child: Obx(
                () => Text(
                  controller.userInitial.value,
                  style: GoogleFonts.lato(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(width: 8.w),
        IconButton(
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: BoxConstraints(minWidth: 40.w, minHeight: 40.w),
          icon: Icon(
            Icons.menu_rounded,
            size: 26.sp,
            color: AppColors.blackColor,
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});

  final DashboardController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller.searchController,
        style: GoogleFonts.lato(fontSize: 14.sp, color: AppColors.blackColor),
        decoration: InputDecoration(
          isDense: true,
          hintText: 'search any product or service',
          hintStyle: GoogleFonts.lato(
            fontSize: 14.sp,
            color: AppColors.signupMuted,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          suffixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.iconColor,
            size: 22.sp,
          ),
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.dashboard,
      width: width(context),
      height: 96.h,
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.item});

  final CategoryItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 88.w,
      height: 51.h,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.categoryCardBg,
          borderRadius: BorderRadius.circular(20.r),
        ),
        alignment: Alignment.center,
        child: InkWell(
          onTap: () {},
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                item.assetPath,
                width: 32.w,
                height: 32.w,
                fit: BoxFit.contain,
              ),
              vSpace(5),
              Text(
                item.label,
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.lato(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProviderTile extends StatelessWidget {
  const _ProviderTile({required this.item});

  final ProviderItem item;

  @override
  Widget build(BuildContext context) {
    final initial =
        item.initial ??
        (item.name.isNotEmpty ? item.name[0].toUpperCase() : '?');

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 26.r,
            backgroundColor: item.avatarColor,
            child: Text(
              initial,
              style: GoogleFonts.lato(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.blackColor,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: GoogleFonts.lato(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackColor,
                  ),
                ),
                vSpace(4),
                Text(
                  item.services,
                  style: GoogleFonts.lato(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackColor,
                    height: 1.35,
                  ),
                ),
                vSpace(2),
                Row(
                  children: [
                    Text(
                      '${item.distanceKm}km',
                      style: GoogleFonts.lato(
                        fontSize: 12.sp,
                        color: AppColors.signupMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    hSpace(10),
                     Text(
                      '${item.rating}',
                      style: GoogleFonts.lato(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor,
                      ),
                    ),
                    hSpace(3),
                    Icon(
                      Icons.star_rounded,
                      size: 16.sp,
                      color: AppColors.starColor,
                    ),
                    SizedBox(width: 4.w),
                  
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
