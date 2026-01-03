import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class JyotishaRashifalCard extends StatelessWidget {
  const JyotishaRashifalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 16.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF3A2C6E),
                    Color(0x553A2C6E),
                    Color(0x003A2C6E),
                  ],
                ),
              ),
            ),
          ),
        ),

        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20.r,
                offset: Offset(0, 10.h),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(left: 16.w, top: 8.h, right: 8.w),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1E2A52), Color(0xFF3A2C6E)],
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Jyotisha & Rashifal",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            "Expert jyotishis available for \nyour needs.",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14.sp,
                              height: 1.3,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 80.w,
                      height: 80.w,
                      child: Image.asset(
                        "assets/images/jyotishRashifalImg-removebg-preview.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(12.w, 16.h, 12.w, 20.h),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        _BottomIconItem(
                          icon: "assets/images/askJyotish.png",
                          label: "Ask a\nJyotishi",
                          badge: "₹51",
                        ),
                        _BottomIconItem(
                          icon: "assets/images/kundali.png",
                          label: "Janm\nKundli",
                        ),
                        _BottomIconItem(
                          icon: "assets/images/fixYouMuhart.png",
                          label: "Talk to a\nJyotishi",
                        ),
                        _BottomIconItem(
                          icon: "assets/images/dainikRashifal.png",
                          label: "Dainik\nRashifal",
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        _BottomIconItem(
                          icon: "assets/images/shubhdina.png",
                          label: "Shubh\nDina",
                          badge: "FREE",
                        ),
                        _BottomIconItem(
                          icon: "assets/images/kundalimathing.png",
                          label: "Kundli\nMatching",
                        ),
                        _BottomIconItem(
                          icon: "assets/images/fixYouMuhart.png",
                          label: "Fix Your\nMuhurt",
                        ),
                        _MoreItem(),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BottomIconItem extends StatelessWidget {
  final String icon;
  final String label;
  final String? badge;

  const _BottomIconItem({required this.icon, required this.label, this.badge});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Image.asset(icon, height: 48.w, width: 48.w),
            if (badge != null)
              Positioned(
                top: -6.h,
                right: -6.w,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: badge == "FREE"
                        ? Colors.green
                        : const Color(0xFFFF8C00),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Text(
                    badge!,
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 11.sp, color: const Color(0xFF333333)),
        ),
      ],
    );
  }
}

class _MoreItem extends StatelessWidget {
  const _MoreItem();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.arrow_forward, size: 26.sp, color: const Color(0xFF8C5A1E)),
        SizedBox(height: 6.h),
        Text(
          "More",
          style: TextStyle(fontSize: 12.sp, color: const Color(0xFF8C5A1E)),
        ),
      ],
    );
  }
}
