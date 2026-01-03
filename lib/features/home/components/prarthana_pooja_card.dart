import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrarthanaPoojaCard extends StatelessWidget {
  const PrarthanaPoojaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF9DB8A0)),
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          /// ================= TOP GREEN SECTION =================
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 16.w, top: 8.h),
            decoration: const BoxDecoration(color: Color(0xFF9DB8A0)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TEXT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Prarthana & Pooja",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        "When you have to do something devotional.",
                        style: TextStyle(
                          fontSize: 14.sp,
                          height: 1.3,
                          color: const Color(0xFFEEF3EE),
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
                    "assets/images/pratrthanaandPooja.png",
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
                  icon: "assets/images/prarthana.png",
                  label: "Prarthana",
                ),
                _bottomItem(
                  icon: "assets/images/bookAPooja.png",
                  label: "Book a\nPooja",
                ),
                _bottomItem(icon: "assets/images/devta.png", label: "Devata"),
                Column(
                  children: [
                    Icon(
                      Icons.arrow_forward,
                      color: const Color(0xFFC98A3A),
                      size: 22.sp,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      "More",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFFC98A3A),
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
          style: TextStyle(fontSize: 12.sp, color: const Color(0xFF3F3F3F)),
        ),
      ],
    );
  }
}
