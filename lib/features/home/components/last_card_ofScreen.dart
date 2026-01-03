import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GaneshArchanaSection extends StatefulWidget {
  final VoidCallback onBackToTop;

  const GaneshArchanaSection({super.key, required this.onBackToTop});

  @override
  State<GaneshArchanaSection> createState() => _GaneshArchanaSectionState();
}

class _GaneshArchanaSectionState extends State<GaneshArchanaSection> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 32.h),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFDF4DB), Color(0xFFFFF1C8)],
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 16.h),

          SizedBox(
            height: 190.h,
            child: PageView(
              controller: _pageController,
              onPageChanged: (i) => setState(() => _currentIndex = i),
              children: [_archanaCard(), _archanaCard(), _archanaCard()],
            ),
          ),

          SizedBox(height: 12.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              3,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                width: _currentIndex == i ? 18.w : 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: _currentIndex == i
                      ? const Color(0xFFE39A3B)
                      : const Color(0xFFE8CFA0),
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          ),

          SizedBox(height: 32.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _BenefitItem(
                  icon: Icons.star_outline,
                  text: "Trusted by\nlakhs of\ndevotees",
                ),
                _BenefitItem(
                  icon: Icons.verified_outlined,
                  text: "100+ Verified\nPandits from\nTemples",
                ),
                _BenefitItem(
                  icon: Icons.translate,
                  text: "Personalised\nto your\ntradition",
                ),
              ],
            ),
          ),

          SizedBox(height: 32.h),

          Text(
            "Eternal Dharma, modern tech – A Bhagiratha Effort 🇮🇳",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.sp, color: const Color(0xFF7A6A45)),
          ),

          SizedBox(height: 32.h),

          GestureDetector(
            onTap: widget.onBackToTop,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: const Color(0xFFE39A3B)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.arrow_upward,
                    size: 16.sp,
                    color: const Color(0xFFE39A3B),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    "BACK TO TOP",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFE39A3B),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _archanaCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1F3B3A), Color(0xFF0F2424)],
        ),
      ),
      child: Row(
        children: [
          /// LEFT IMAGE
          ClipRRect(
            borderRadius: BorderRadius.horizontal(left: Radius.circular(16.r)),
            child: Image.asset(
              "assets/images/loginToDharma.png",
              width: 130.w,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// RIGHT CONTENT
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// PRICE
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE53935),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        "₹51",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  /// TITLE
                  Text(
                    "Perform Ganesh Archana",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 6.h),

                  /// SUBTITLE
                  Text(
                    "To overcome obstacles and start fresh",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13.sp,
                      height: 1.3,
                    ),
                  ),

                  SizedBox(height: 12.h),

                  const _BookNowButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BenefitItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _BenefitItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFE39A3B), size: 28.sp),
        SizedBox(height: 8.h),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.sp,
            height: 1.4,
            color: const Color(0xFF6B5B3E),
          ),
        ),
      ],
    );
  }
}

class _BookNowButton extends StatelessWidget {
  const _BookNowButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: const Color(0xFFE39A3B),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        "BOOK NOW",
        style: TextStyle(
          fontSize: 12.sp,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
