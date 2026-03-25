
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_ietech/app/constants/colors.dart';
import 'package:test_ietech/app/widgets/space.dart';


class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    super.key,
    this.obscureText = false,
    this.controller,
    this.hint,
    this.label,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.contentPadding,
    this.onFieldSubmitted,
    this.textInputAction,
    this.autoFocus,
    this.autofillHints,
    this.readOnly,
    this.onTap,
    this.isRequired,
    this.hintFont,
    this.radius,
    this.height,
    this.hintColor,
    this.labelColor,
    this.textColor,
    this.borderColor,
    this.fillColor,
    this.errorColor,
    this.cursorColor,
    this.widths,
    this.suffix,
    this.isChat,
    this.inputFormatters,
  });

  final bool obscureText;
  final TextEditingController? controller;
  final String? hint;
  final String? label;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final Function(String)? onChanged;
  final EdgeInsetsGeometry? contentPadding;
  final TextInputAction? textInputAction;
  final bool? autoFocus;
  final bool? readOnly;
  final double? hintFont;
  final double? radius;
  final double? height;
  final double? widths;
  final bool? isChat;

  final Function(String)? onFieldSubmitted;
  final Iterable<String>? autofillHints;
  final void Function()? onTap;
  final bool? isRequired;
  final Color? hintColor;
  final Color? labelColor;
  final Color? textColor;
  final Color? borderColor;
  final Color? fillColor;
  final Color? errorColor;
  final Color? cursorColor;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible: label != null,
          child: RichText(
            text: TextSpan(
              text: label ?? "",
              style: GoogleFonts.urbanist(
                color: AppColors.blackColor,
                fontSize: 14.5.sp, 
                textStyle: Theme.of(context).textTheme.bodyMedium,
                fontWeight: FontWeight.w500,
              ),
              children: [
                TextSpan(
                  text: isRequired == true ? " *" : "",
                  style: GoogleFonts.urbanist(
                    color: Get.theme.colorScheme.error,
                    fontSize: 14.5.sp,
                    textStyle: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              ],
            ),
          ),
        ),
        vSpace(5),
        SizedBox(
          width: widths,
          height: height ?? 70.h,
          child: TextFormField(
            onTap: onTap,
            inputFormatters: inputFormatters,
            focusNode: FocusNode(),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            obscureText: obscureText,
            controller: controller,
            showCursor: true,
            keyboardType: keyboardType,
            onFieldSubmitted: onFieldSubmitted,
            onChanged: onChanged,
            readOnly: readOnly ?? false,
            textInputAction: textInputAction,
            autofillHints: autofillHints,
            decoration: InputDecoration(
              suffix: suffix,
              filled: true,
              isDense: true,
              helperText: ' ',
              focusColor: Get.theme.colorScheme.primary,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: borderColor ??
                      Get.theme.colorScheme.surfaceContainerHighest,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(radius ?? 8.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: borderColor ?? Get.theme.colorScheme.primary,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(radius ?? 8.r),
              ),
              fillColor: fillColor ?? Colors.transparent,
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: borderColor ??
                      Get.theme.colorScheme.surfaceContainerHighest,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(radius ?? 8.r),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: errorColor ?? Get.theme.colorScheme.error,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(radius ?? 8.r),
              ),
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: errorColor ?? Get.theme.colorScheme.error,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(radius ?? 8.r),
              ),
              suffixIconColor: Get.theme.colorScheme.surfaceContainerHighest,
              prefixIconColor: Get.theme.colorScheme.surfaceContainerHighest,
              hintText: hint,
              hintStyle: GoogleFonts.urbanist(
                color: hintColor ??
                    Get.theme.colorScheme.onSurface.withOpacity(0.5),
                fontSize: 13.5.sp, 
              ),
              suffixIconConstraints: BoxConstraints(
                maxWidth: isChat == true ? 60.w : 40.w,
                maxHeight: 40.h,
              ),
              contentPadding: contentPadding ??
                  EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 20.h,
                  ),
              labelStyle: GoogleFonts.lato(
                color: AppColors.blackColor
              ), // Customize label text color
            ),
            autofocus: autoFocus ?? false,
            style: GoogleFonts.urbanist(
              color: textColor ?? Get.theme.colorScheme.onSurface,
              fontSize: 13.5.sp, 
              fontWeight: FontWeight.w400,
              textStyle: Theme.of(context).textTheme.bodyMedium,
            ), 
            cursorColor: cursorColor ?? Get.theme.colorScheme.onSurface,
            validator: validator,
          ),
        ),
      ],
    );
  }
}


