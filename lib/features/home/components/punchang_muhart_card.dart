import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dharmayana/core/const/appColors.dart';

class PanchangMuhurtCard extends StatelessWidget {
  const PanchangMuhurtCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFFFE08A)),
        borderRadius: BorderRadius.circular(24.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          /// ================= TOP YELLOW SECTION =================
          Container(
            padding: EdgeInsets.only(left: 16.w, top: 8.h),
            decoration: const BoxDecoration(color: Color(0xFFFFE08A)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TEXT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Panchang & Muhurt",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF7A3E00),
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        "Panchang and Muhurt for your location",
                        style: TextStyle(
                          fontSize: 13.sp,
                          height: 1.3,
                          color: const Color(0xFF8C5A1E),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 12.w),

                /// RIGHT IMAGE
                SizedBox(
                  width: 80.w,
                  height: 80.h,
                  child: Image.asset(
                    "assets/images/Screenshot_2026-01-01_at_5.27.27_PM-removebg-preview.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),

          /// ================= BOTTOM WHITE SECTION =================
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 16.h, 12.w, 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _bottomItem(
                  icon: "assets/images/panchang.png",
                  label: "Panchang",
                ),
                _bottomItem(
                  icon: "assets/images/fixYouMuhart.png",
                  label: "Fix Your\nMuhurt",
                ),
                _bottomItem(
                  icon: "assets/images/festivels.png",
                  label: "Festivals",
                ),
                Column(
                  children: [
                    Icon(
                      Icons.arrow_forward,
                      color: AppColors.orange,
                      size: 22.sp,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      "More",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF8C5A1E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomItem({required String icon, required String label}) {
    return Column(
      children: [
        Image.asset(icon, height: 44.w, width: 44.w, fit: BoxFit.contain),
        SizedBox(height: 6.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12.sp, color: const Color(0xFF7A3E00)),
        ),
      ],
    );
  }
}
