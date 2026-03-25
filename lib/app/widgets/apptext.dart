// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_ietech/app/constants/colors.dart';


class LaoMnTitleText extends StatelessWidget {
  const LaoMnTitleText(
    this.data, {
    super.key,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.maxLines,
    this.textAlign,
    this.fontFamily = 'Lao MN',
    this.fontFamilyFallback = const ['Georgia', 'Noto Serif', 'serif'],
  });

  final String data;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextAlign? textAlign;
  final String fontFamily;
  final List<String> fontFamilyFallback;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      textAlign: textAlign ?? TextAlign.left,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
        fontSize: (fontSize ?? 28).sp,
        fontWeight: fontWeight ?? FontWeight.w700,
        color: color ?? AppColors.blackColor,
        height: 1.15,
      ),
    );
  }
}

class SmallAppText extends StatelessWidget {
  SmallAppText(this.data,
      {super.key,
      this.color,
      this.fontSize,
      this.fontWeight,
      this.alignment,
      this.overflow,
      this.maxLines,
      this.canCopy,
      this.decoration});
  String data;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? alignment;
  final bool? canCopy;
  final TextOverflow? overflow;
  final int? maxLines;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        if (canCopy == true) {
          Clipboard.setData(ClipboardData(text: data));
        }
      },
      child: Text(
        data,
        textAlign: alignment,
        overflow: overflow ?? TextOverflow.ellipsis,
        maxLines: maxLines ?? 999,
        style: GoogleFonts.lato(
          textStyle: const TextStyle(
            fontFamilyFallback: ['Roboto'],
          ),
          color: color,
          fontSize: (fontSize ?? 13).sp,
          fontWeight: fontWeight ?? FontWeight.w400,
          decoration: decoration,
          decorationColor: AppColors.primary,
        ),
      ),
    );
  }
}

class SmallApp2Text extends StatelessWidget {
  SmallApp2Text(this.data,
      {super.key,
      this.color,
      this.fontSize,
      this.fontWeight,
      this.alignment,
      this.overflow,
      this.maxLines,
      this.canCopy,
      this.decoration});
  String data;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? alignment;
  final bool? canCopy;
  final TextOverflow? overflow;
  final int? maxLines;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        if (canCopy == true) {
          Clipboard.setData(ClipboardData(text: data));
        }
      },
      child: Text(
        data,
        textAlign: alignment,
        overflow: overflow ?? TextOverflow.ellipsis,
        maxLines: maxLines ?? 999,
        style: GoogleFonts.inter(
          textStyle: const TextStyle(
            fontFamilyFallback: ['Roboto'],
          ),
          color: color,
          fontSize: (fontSize ?? 12).sp,
          fontWeight: fontWeight ?? FontWeight.w400,
          decoration: decoration,
        ),
      ),
    );
  }
}

class MedAppText extends StatelessWidget {
  MedAppText(
    this.data, {
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.overflow,
    this.maxLines,
    this.alignment,
    this.canCopy,
  });
  String data;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? alignment;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool? canCopy;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        if (canCopy == true) {
          Clipboard.setData(ClipboardData(text: data));
        }
      },
      child: Text(
        data,
        textAlign: alignment,
        overflow: overflow ?? TextOverflow.ellipsis,
        maxLines: maxLines ?? 999,
        style: GoogleFonts.instrumentSans(
          textStyle: const TextStyle(
            fontFamilyFallback: ['Roboto'],
          ),
          color: color ?? Get.theme.colorScheme.onSurface,
          fontSize: (fontSize ?? 16).sp, // increased default
          fontWeight: fontWeight ?? FontWeight.w500,
        ),
      ),
    );
  }
}

class BigAppText extends StatelessWidget {
  BigAppText(
    this.data, {
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.canCopy,
  });
  String data;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final bool? canCopy;
  final TextOverflow? overflow;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        if (canCopy == true) {
          Clipboard.setData(ClipboardData(text: data));
        }
      },
      child: Text(
        data,
        textAlign: textAlign ?? TextAlign.left,
        overflow: overflow ?? TextOverflow.ellipsis,
        maxLines: maxLines ?? 999,
        style: GoogleFonts.instrumentSans(
          color: color ?? Get.theme.colorScheme.onSurface,
          fontSize: (fontSize ?? 20).sp, // increased default
          fontWeight: fontWeight ?? FontWeight.w800,
        ),
      ),
    );
  }
}

