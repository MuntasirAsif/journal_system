import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

InputDecoration baseInputDecoration({
  required String labelText,
  String? hintText,
  TextStyle? hintStyle,
}) {
  return InputDecoration(
    labelText: labelText,
    hintText: hintText,
    hintStyle: hintStyle ?? TextStyle(color: Colors.grey, fontSize: 12.sp),
    contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
  );
}

TextStyle inputTextStyle({
  Color color = Colors.black,
  FontWeight fontWeight = FontWeight.w400,
}) {
  return TextStyle(
    color: color,
    fontWeight: fontWeight,
  );
}
