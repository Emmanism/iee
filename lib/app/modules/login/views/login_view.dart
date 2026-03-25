import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:test_ietech/app/constants/colors.dart';
import 'package:test_ietech/app/routes/app_pages.dart';
import 'package:test_ietech/app/constants/images.dart';
import 'package:test_ietech/app/widgets/apptext.dart';
import 'package:test_ietech/app/widgets/app_elevated_button.dart';
import 'package:test_ietech/app/widgets/space.dart';
import 'package:test_ietech/app/widgets/textfields.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final fieldBorder = AppColors.borderColor;
    const fieldFill = Colors.white;

    return Scaffold(
      backgroundColor: AppColors.signupBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    elevation: 0,
                    shadowColor: Colors.black12,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Get.back<void>(),
                      child: SizedBox(
                        width: 40.w,
                        height: 40.w,
                        child: Icon(
                          Icons.chevron_left_rounded,
                          color: AppColors.iconColor,
                          size: 26.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              vSpace(25),
              const LaoMnTitleText(
                'Welcome Back',
                fontWeight: FontWeight.w400,
              ),
              vSpace(22),
              AppTextFormField(
                controller: controller.emailController,
                label: 'Email',
                hint: '',
                fillColor: fieldFill,
                borderColor: fieldBorder,
                labelColor: AppColors.blackColor,
                textColor: AppColors.blackColor,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              Obx(
                () => AppTextFormField(
                  controller: controller.passwordController,
                  label: 'Password',
                  hint: '',
                  obscureText: controller.obscurePassword.value,
                  fillColor: fieldFill,
                  borderColor: fieldBorder,
                  labelColor: AppColors.blackColor,
                  textColor: AppColors.blackColor,
                  textInputAction: TextInputAction.done,
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: IconButton(
                      onPressed: controller.toggleObscurePassword,
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFE8E8E8),
                        padding: EdgeInsets.all(6.w),
                        minimumSize: Size(36.w, 36.w),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      icon: Icon(
                        controller.obscurePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 18.sp,
                        color: AppColors.iconColor,
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
                  child: GestureDetector(
                    onTap: (){},
                    child: SmallAppText(
                      'Forgot password?',
                      color: AppColors.linkBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              vSpace(20),
              AppElevatedButton(
                radius: 24.r,
                title: 'Login',
                bgColor: AppColors.signupAccentRed,
                textColor: Colors.white,
                height: 54.h,
                onPressed: controller.onLogin,
              ),
              vSpace(24),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      height: 1,
                      thickness: 1,
                      color: fieldBorder,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    child: SmallAppText(
                      'or',
                      color: AppColors.signupMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      height: 1,
                      thickness: 1,
                      color: fieldBorder,
                    ),
                  ),
                ],
              ),
              vSpace(24),
              OutlinedButton(
                onPressed: controller.onGoogleLogin,
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.blackColor,
                  side: BorderSide(color: fieldBorder, width: 1),
                  minimumSize: Size(double.infinity, 54.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AppImages.googleG,
                      width: 22.w,
                      height: 22.w,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.g_mobiledata_rounded,
                        size: 28.sp,
                        color: AppColors.blackColor,
                      ),
                    ),
                    hSpace(12),
                    Flexible(
                      child: SmallAppText(
                        'Login with google',
                        color: AppColors.blackColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        alignment: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              vSpace(15),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SmallAppText(
                    "Don't have an account? ",
                    color: AppColors.blackColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(Routes.SIGNUP),
                    child: IntrinsicWidth(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SmallAppText(
                            'Signup',
                            color: AppColors.blackColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                          Container(
                            height: 1,
                            color: AppColors.blackColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              vSpace(24),
            ],
          ),
        ),
      ),
    );
  }
}
