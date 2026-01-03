import 'package:dharmayana/features/auth/components/commer_helper_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectLanguagePage extends StatelessWidget {
  const SelectLanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return whiteContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Select Language",
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 20.h),

          radioTile("English", true),
          radioTile("Hindi (हिंदी)", false),

          const Spacer(),

          continueButton(() {}),
        ],
      ),
    );
  }
}
