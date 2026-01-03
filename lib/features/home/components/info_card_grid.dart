import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoCardsGrid extends StatelessWidget {
  const InfoCardsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _InfoCard(
                  title: "Dhyana",
                  subtitle: "Meditate for calm, focus, and clarity.",
                  icon: Icons.self_improvement,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: _InfoCard(
                  title: "Learn More",
                  subtitle: "For the curious mind – to go deeper.",
                  icon: Icons.menu_book,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: _InfoCard(
                  title: "Daily Rituals",
                  subtitle: "Simple rituals for everyday devotion.",
                  icon: Icons.wb_sunny,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: _InfoCard(
                  title: "Wisdom",
                  subtitle: "Ancient knowledge for modern life.",
                  icon: Icons.lightbulb_outline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _InfoCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.h,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xFFFFE8A3), width: 1.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Icon(icon, size: 26.sp, color: const Color(0xFFB08A3E)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF5A4632),
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.sp,
                  height: 1.3,
                  color: const Color(0xFF8A7A65),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
