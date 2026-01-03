import 'package:dharmayana/core/const/router.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllowNotificationsScreen extends StatelessWidget {
  const AllowNotificationsScreen({super.key});

  void showNotificationDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Column(
            children: [
              Icon(CupertinoIcons.bell_fill, size: 28.sp),
              SizedBox(height: 8.h),
              Text(
                "Allow Dharmayana to send you notifications?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                router.goNamed(Routes.homeScreen.name);
              },
              child: Text("Allow", style: TextStyle(fontSize: 14.sp)),
            ),
            CupertinoDialogAction(
              onPressed: () {
                router.goNamed(Routes.homeScreen.name);
              },
              isDestructiveAction: true,
              child: Text("Don’t Allow", style: TextStyle(fontSize: 14.sp)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Finally, allow us to keep you\nupdated",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22.sp,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 12.h),

            Text(
              "Stay up to date on Panchang, festival,\nVrat on the app",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 14.sp),
            ),

            SizedBox(height: 32.h),

            SizedBox(
              width: double.infinity,
              height: 52.h,
              child: ElevatedButton(
                onPressed: () {
                  showNotificationDialog(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF1C27B),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26.r),
                  ),
                ),
                child: Text(
                  "ALLOW NOTIFICATIONS",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF3E6F5E),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
