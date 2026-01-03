import 'package:dharmayana/features/auth/bloc/auth_bloc.dart';
import 'package:dharmayana/features/auth/components/allow_notification_screen.dart';
import 'package:dharmayana/features/auth/components/city_selection_screen.dart';
import 'package:dharmayana/features/auth/components/city_updated_screen.dart';
import 'package:dharmayana/features/auth/components/commer_helper_widgets.dart';
import 'package:dharmayana/features/auth/components/final_onbording_screen.dart';
import 'package:dharmayana/features/auth/components/pageview_details.dart';
import 'package:dharmayana/features/auth/components/state_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

enum OnboardingStep { region, language, finalText, chooseCity }

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int _currentPage = 0;
  OnboardingStep _currentStep = OnboardingStep.region;
  String? _selectedCity;

  static const int totalScreens = 6;

  void _onCitySelected(String city) {
    setState(() {
      _selectedCity = city;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  void _goToAllowNotifications() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3E6F5E),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: _handlePageChange,
            children: [
              const TopStaticPage(
                imagePath:
                    "assets/images/jyotishRashifalImg-removebg-preview.png",
                title: "Choose your ancestral home,\nnot your current location",
              ),
              const TopStaticPage(
                imagePath: "assets/images/mobileHomeImg-removebg-preview.png",
                imageHeight: 350,
                imageWidth: 280,
              ),
              const FinalOnboardingText(),
              CitySelectionScreen(onCitySelected: _onCitySelected),
              CityConfirmedScreen(
                key: ValueKey(_selectedCity),
                city: _selectedCity ?? "",
                onDone: _goToAllowNotifications,
              ),

              const AllowNotificationsScreen(),
            ],
          ),

          Positioned(
            top: 80.h,
            left: 20.w,
            right: 20.w,
            child: progressIndicator(),
          ),

          if (_currentStep == OnboardingStep.region ||
              _currentStep == OnboardingStep.language)
            DraggableScrollableSheet(
              initialChildSize: _currentStep == OnboardingStep.language
                  ? 0.59
                  : 0.7,
              minChildSize: _currentStep == OnboardingStep.language
                  ? 0.45
                  : 0.7,
              maxChildSize: _currentStep == OnboardingStep.language ? 0.6 : 0.9,
              builder: (context, scrollController) {
                return Container(
                  padding: EdgeInsets.fromLTRB(20.w, 0.h, 20.w, 90.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32.r),
                    ),
                  ),
                  child: ListView(
                    controller: scrollController,
                    physics: _currentStep == OnboardingStep.language
                        ? const NeverScrollableScrollPhysics()
                        : const BouncingScrollPhysics(),
                    children: [
                      _currentStep == OnboardingStep.region
                          ? _regionContent()
                          : _languageContent(),
                    ],
                  ),
                );
              },
            ),

          if (_currentStep == OnboardingStep.region ||
              _currentStep == OnboardingStep.language)
            Positioned(
              left: 20.w,
              right: 20.w,
              bottom: 16.h,
              child: continueButton(_onContinue),
            ),

          if (_currentStep == OnboardingStep.finalText ||
              _currentStep == OnboardingStep.chooseCity)
            Positioned(
              top: 50.h,
              right: 20.w,
              child: TextButton(
                onPressed: _goToChooseCity,
                child: Text(
                  "SKIP",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _handlePageChange(int index) {
    setState(() {
      _currentPage = index;
      if (index < OnboardingStep.values.length) {
        _currentStep = OnboardingStep.values[index];
      }
    });
  }

  void _onContinue() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _goToChooseCity() {
    setState(() => _currentStep = OnboardingStep.chooseCity);

    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Widget _regionContent() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        String? selected;

        if (state is StateSelectedState) {
          selected = state.selectedState;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Your Native Region or\nTradition",
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16.h),
            searchBar(),
            SizedBox(height: 20.h),
            Center(
              child: Text(
                "MOST POPULAR",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStateCard(
                  context,
                  "Andhra Pradesh",
                  "ఆంధ్రప్రదేశ్",
                  selected,
                ),
                _buildStateCard(context, "Bihar", "बिहार", selected),
                _buildStateCard(context, "Gujarat", "ગુજરાત", selected),
                _buildStateCard(context, "Karnataka", "ಕರ್ನಾಟಕ", selected),
                _buildStateCard(context, "Maharashtra", "महाराष्ट्र", selected),
                _buildStateCard(context, "Telangana", "తెలంగాణ", selected),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _languageContent() {
    String selectedLanguage = "English";
    return StatefulBuilder(
      builder: (context, setLocalState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Choose Your Preferred Language",
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6.h),
            Text(
              "These languages are available for Uttar Pradesh.",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey),
            ),
            SizedBox(height: 24.h),
            RadioListTile<String>(
              value: "English",
              groupValue: selectedLanguage,
              onChanged: (v) => setLocalState(() => selectedLanguage = v!),
              title: Text("English", style: TextStyle(fontSize: 15.sp)),
              activeColor: const Color(0xFF3E6F5E),
              contentPadding: EdgeInsets.zero,
            ),
            RadioListTile<String>(
              value: "Hindi",
              groupValue: selectedLanguage,
              onChanged: (v) => setLocalState(() => selectedLanguage = v!),
              title: Text("हिन्दी (Hindi)", style: TextStyle(fontSize: 15.sp)),
              activeColor: const Color(0xFF3E6F5E),
              contentPadding: EdgeInsets.zero,
            ),
          ],
        );
      },
    );
  }

  Widget progressIndicator() {
    final double progress = (_currentPage + 1) / totalScreens;
    final double barWidth = 200.w;

    return Row(
      children: [
        Icon(Icons.arrow_back_ios, color: Colors.white, size: 18.sp),
        SizedBox(width: 90.w),
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: Container(
            height: 4.h,
            width: barWidth,
            color: Colors.white.withOpacity(0.4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                height: 4.h,
                width: barWidth * progress,
                color: const Color(0xFFF1C27B),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildStateCard(
  BuildContext context,
  String title,
  String sub,
  String? selected,
) {
  return StateCard(
    title: title,
    sub: sub,
    isSelected: selected == title,
    onTap: () {
      context.read<AuthBloc>().add(SelectStateEvent(stateName: title));
    },
  );
}
