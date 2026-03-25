import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget elevatedContainer({
  required Widget child,
  double? height,
  double? width,
  Color? bgColor,
  double? radius,
  Color? borderColor,
  Color? boxColor,
  double? borderWidth,
  bool hasBorder = true,
  BorderSide borderSide = BorderSide.none,

}) {
  return Container(
    constraints: height == null ? null : BoxConstraints(minHeight: height),
    width: width ?? double.maxFinite,
    decoration: BoxDecoration(
      color: bgColor ?? Get.theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(radius ?? 16.r),
      border: Border.all(
        color: borderColor ?? Get.theme.colorScheme.surfaceContainerHighest,
        width: 1.w,
      ),
    ),
    child: child,
  );
}
