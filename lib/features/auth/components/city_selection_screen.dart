import 'package:dharmayana/features/auth/components/enter_cityLocation_manually.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CitySelectionScreen extends StatelessWidget {
  final void Function(String city) onCitySelected;

  const CitySelectionScreen({
    super.key,
    required this.onCitySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          const Spacer(),

          Text(
            "Next, Choose Your City or Town",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22.sp,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 12.h),

          Text(
            "so that we can show sunrise, Panchang\nand festivals for your place.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14.sp,
            ),
          ),

          SizedBox(height: 32.h),

          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF1C27B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(26.r),
                ),
              ),
              child: Text(
                "DETECT MY CITY",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF3E6F5E),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),

          SizedBox(height: 14.h),

          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFF1C27B)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(26.r),
                ),
              ),
              onPressed: () async {
                final city = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManualCityEntryScreen(),
                  ),
                );

                if (city != null) {
                  onCitySelected(city);
                }
              },
              child: Text(
                "ENTER MANUALLY",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFFF1C27B),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),

          const Spacer(),

          Padding(
            padding: EdgeInsets.only(bottom: 24.h),
            child: Text(
              "Only used for your city's timings. We don’t track you.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white60,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
