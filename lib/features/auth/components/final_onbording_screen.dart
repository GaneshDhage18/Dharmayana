import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FinalOnboardingText extends StatelessWidget {
  const FinalOnboardingText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "Perfect!\n",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              TextSpan(
                text: "The app will be customized for\n",
                style: TextStyle(fontSize: 16.sp, color: Colors.white),
              ),
              TextSpan(
                text: "Uttar Pradesh (उत्तर प्रदेश)\n",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFF1C27B),
                ),
              ),
              TextSpan(
                text: "in ",
                style: TextStyle(fontSize: 16.sp, color: Colors.white),
              ),
              TextSpan(
                text: "English.",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFF1C27B),
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
