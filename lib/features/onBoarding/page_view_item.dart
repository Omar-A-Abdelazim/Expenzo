import 'package:expenzo/core/constant.dart';
import 'package:flutter/material.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });
  final String image;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: SizeConstants.screenHeight! * 0.125),
        Image.asset(image, height: 366, width: 353),
        SizedBox(height: SizeConstants.screenHeight! * 0.023),
        Text(
          textAlign: TextAlign.center,
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: kTitleWeight,
            color: kTextColor,
            fontFamily: kOnboardingFamily,
          ),
        ),
        SizedBox(height: SizeConstants.screenHeight! * 0.018),
        Text(
          textAlign: TextAlign.center,
          subtitle,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: kSubtitleWeight,
            color: kTextColor,
            fontFamily: kOnboardingFamily,
          ),
        ),
      ],
    );
  }
}
