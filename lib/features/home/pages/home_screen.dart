import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dharmayana/core/const/appColors.dart';
import 'package:dharmayana/core/const/lists.dart';
import 'package:dharmayana/features/home/components/app_bar.dart';
import 'package:dharmayana/features/home/components/carousel_card.dart';
import 'package:dharmayana/features/home/components/recent_items.dart';
import 'package:dharmayana/features/home/components/update_dot.dart';
import 'package:dharmayana/features/home/components/updates_stories.dart';
import 'package:dharmayana/features/home/components/punchang_muhart_card.dart';
import 'package:dharmayana/features/home/components/jyotisha_rashifal_card.dart';
import 'package:dharmayana/features/home/components/prarthana_pooja_card.dart';
import 'package:dharmayana/features/home/components/login_dharma_card.dart';
import 'package:dharmayana/features/home/components/info_card_grid.dart';
import 'package:dharmayana/features/home/components/last_card_ofScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final PageController _carouselController = PageController();
  final ScrollController _mainScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        controller: _mainScrollController,
        slivers: [
          SliverAppBar(
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            toolbarHeight: 72.h,
            expandedHeight: 72.h,
            flexibleSpace: const TopAppBar(),
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: 24.h),

                _sectionTitle("UPDATES"),

                SizedBox(height: 16.h),

                SizedBox(
                  height: 124.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    itemCount: godsDummyData.length,
                    itemBuilder: (context, index) {
                      final god = godsDummyData[index];
                      return UpdateStories(
                        title: god["name"]!,
                        imageUrl: god["image"]!,
                      );
                    },
                  ),
                ),

                SizedBox(height: 20.h),

                SizedBox(
                  height: 190.h,
                  child: PageView.builder(
                    controller: _carouselController,
                    itemCount: carouselData.length,
                    onPageChanged: (i) {
                      setState(() => currentIndex = i);
                    },
                    itemBuilder: (context, index) {
                      final item = carouselData[index];
                      return CarouselCard(
                        heading: item["heading"]!,
                        title: item["title"]!,
                        subtitle: item["subtitle"]!,
                        imageUrl: item["image"]!,
                        onNext: () {
                          if (currentIndex < carouselData.length - 1) {
                            _carouselController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                      );
                    },
                  ),
                ),

                SizedBox(height: 10.h),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.dot,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    "${currentIndex + 1}/${carouselData.length}",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                SizedBox(height: 24.h),

                _sectionTitle("RECENTS"),

                SizedBox(height: 16.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RecentItem(
                      title: "Janm Kundli",
                      imagePath: "assets/images/kundali.png",
                    ),
                    SizedBox(width: 32.w),
                    RecentItem(
                      title: "Ask a\nJyotishi",
                      imagePath: "assets/images/askJyotish.png",
                    ),
                  ],
                ),

                SizedBox(height: 42.h),

                _sectionTitle("DISCOVER DHARMAYANA"),

                SizedBox(height: 42.h),

                const PanchangMuhurtCard(),
                SizedBox(height: 28.h),
                const JyotishaRashifalCard(),
                SizedBox(height: 28.h),
                const PrarthanaPoojaCard(),
                SizedBox(height: 40.h),
                LoginDharmayanaCard(),
                SizedBox(height: 40.h),

                _sectionTitle("MORE ON DHARMAYANA"),

                SizedBox(height: 36.h),
                const InfoCardsGrid(),
                SizedBox(height: 36.h),

                GaneshArchanaSection(
                  onBackToTop: () {
                    _mainScrollController.animateTo(
                      0,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(children: [updatesDot(3), updatesDot(4.5), updatesDot(8)]),
        Text(
          "— $text —",
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.muted,
            letterSpacing: 1,
          ),
        ),
        Row(children: [updatesDot(8), updatesDot(4.5), updatesDot(3)]),
      ],
    );
  }
}
