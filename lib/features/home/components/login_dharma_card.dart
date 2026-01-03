import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginDharmayanaCard extends StatelessWidget {
  const LoginDharmayanaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: const Color(0xFFFFF1C8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          /// LEFT CONTENT
          Expanded(
            flex: 6,
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 18.h, 12.w, 18.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Login to Dharmayana",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF3F4A3C),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    "Login to unlock full access to Dharmayana.",
                    style: TextStyle(
                      fontSize: 13.sp,
                      height: 1.3,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),
                  SizedBox(height: 14.h),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE39A3B),
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.w,
                        vertical: 10.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      "LOGIN",
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// RIGHT IMAGE
          SizedBox(
            height: 160.h,
            width: 100.w,
            child: Image.asset(
              "assets/images/loginToDharma.png",
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
