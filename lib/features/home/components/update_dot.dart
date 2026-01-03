import 'package:dharmayana/core/const/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget updatesDot(double size) {
  return Container(
    width: size.w,
    height: size.w,
    margin: EdgeInsets.symmetric(horizontal: 2.w),
    decoration: BoxDecoration(color: AppColors.muted, shape: BoxShape.circle),
  );
}
