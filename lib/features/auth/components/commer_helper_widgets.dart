import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget whiteContainer({required Widget child}) {
  return Container(
    padding: EdgeInsets.all(20.w),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
    ),
    child: child,
  );
}

Widget continueButton(VoidCallback onTap) {
  return SizedBox(
    width: double.infinity,
    height: 50.h,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF1C27B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.r),
        ),
      ),
      onPressed: onTap,
      child: Text(
        "CONTINUE",
        style: TextStyle(
          fontSize: 14.sp,
          color: Colors.white,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    ),
  );
}

Widget radioTile(String title, bool selected) {
  return ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(title, style: TextStyle(fontSize: 15.sp)),
    trailing: Icon(
      selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
      size: 20.sp,
      color: selected ? Colors.orange : Colors.grey,
    ),
  );
}

Widget searchBar() {
  return Container(
    height: 48.h,
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    decoration: BoxDecoration(
      color: const Color(0xFFF5F5F5),
      borderRadius: BorderRadius.circular(24.r),
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(
            "Search for",
            style: TextStyle(color: Colors.grey, fontSize: 14.sp),
          ),
        ),
        Icon(Icons.search, color: Colors.grey, size: 20.sp),
      ],
    ),
  );
}

Widget stateTile(String title) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 10.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
        ),
        Icon(Icons.radio_button_unchecked, size: 20.sp),
      ],
    ),
  );
}
