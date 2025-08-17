import 'package:expenzo/core/constant.dart';
import 'package:expenzo/core/custom_button.dart';
import 'package:expenzo/features/home/home_screen.dart';
import 'package:expenzo/features/onBoarding/custome_page_view.dart';
import 'package:expenzo/features/onBoarding/dots_indicator.dart';
import 'package:flutter/material.dart';

class OnboardingBody extends StatefulWidget {
  const OnboardingBody({super.key});

  @override
  State<OnboardingBody> createState() => _OnboardingBodyState();
}

class _OnboardingBodyState extends State<OnboardingBody> {
  PageController? pageController;

  int currentPage = 0;

  @override
  void initState() {
    pageController = PageController(initialPage: 0)
      ..addListener(() {
        setState(() {});
      });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomePageView(
          pageController: pageController,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: SizeConstants.screenHeight! * 0.2,
          child: CustomeDotsIndicator(dotsIndex: currentPage.toDouble()),
        ),
        Visibility(
          visible:
              (pageController?.hasClients ?? false) &&
              (pageController!.page!.round() != 2),
          child: Positioned(
            top: 70,
            right: 20,
            child: TextButton(
              onPressed: () {
                pageController?.animateToPage(
                  2,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              },
              child: const Text(
                "Skip",
                style: TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: kOnboardingFamily,
                ),
              ),
            ),
          ),
        ),

        Positioned(
          right: SizeConstants.screenWidth! * 0.04,
          left: SizeConstants.screenWidth! * 0.04,
          bottom: SizeConstants.screenHeight! * 0.09,
          child: CustomButton(
            onTap: () {
              if (currentPage < 2) {
                pageController?.nextPage(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              } else {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              }
            },
            text: currentPage == 2 ? 'Start tracking your money!' : 'Continue',
          ),
        ),
      ],
    );
  }
}
