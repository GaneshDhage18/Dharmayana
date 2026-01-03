import 'package:dharmayana/core/const/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopAppBar extends StatelessWidget {
  const TopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140.h,
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 62.h,
        bottom: 20.h,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.primaryVerticalGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "🌷Dharmāyana",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 28.w),
                child: Row(
                  children: [
                    Text(
                      "Lucknow",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      color: AppColors.bg,
                      size: 20.sp,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Spacer(),

          Container(
            height: 30.w,
            width: 30.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: Icon(Icons.settings, color: Colors.white, size: 20.sp),
          ),

          SizedBox(width: 12.w),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              "LOGIN",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.orange,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
