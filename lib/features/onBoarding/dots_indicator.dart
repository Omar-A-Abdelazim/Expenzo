import 'package:dots_indicator/dots_indicator.dart';
import 'package:expenzo/core/constant.dart';
import 'package:flutter/material.dart';

class CustomeDotsIndicator extends StatelessWidget {
  const CustomeDotsIndicator({super.key, required this.dotsIndex});
  final double dotsIndex;
  @override
  Widget build(BuildContext context) {
    return DotsIndicator(
      dotsCount: 3,
      position: dotsIndex,
      decorator: DotsDecorator(
        size: const Size(25, 10),
        activeSize: const Size(50, 10),
        color: kDotsColor,
        activeColor: kMainColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
