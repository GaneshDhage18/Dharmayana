import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopStaticPage extends StatelessWidget {
  final String? imagePath;
  final String? title;
  final double? imageHeight;
  final double? imageWidth;

  const TopStaticPage({
    super.key,
    this.imagePath,
    this.title,
    this.imageHeight,
    this.imageWidth,
  });

  @override
  Widget build(BuildContext context) {
    final bool isFinalScreen = imagePath == null;

    return Column(
      children: [
        if (!isFinalScreen) SizedBox(height: 100.h),

        if (imagePath != null)
          Image.asset(
            imagePath!,
            height: (imageHeight ?? 80).h,
            width: (imageWidth ?? 80).w,
            fit: BoxFit.contain,
          ),

        if (isFinalScreen) const Spacer(),

        if (title != null)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 8.h,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF5E6B8),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              title!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF3E6F5E),
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
              ),
            ),
          ),

        if (isFinalScreen) const Spacer(),
      ],
    );
  }
}
