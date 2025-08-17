import 'package:expenzo/features/onBoarding/page_view_item.dart';
import 'package:flutter/material.dart';

class CustomePageView extends StatelessWidget {
  const CustomePageView({
    super.key,
    this.pageController,
    required this.onPageChanged,
  });

  final PageController? pageController;
  final Function(int) onPageChanged;

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: pageController,
      onPageChanged: onPageChanged,
      children: [
        PageViewItem(
          image: 'assets/images/wallet.png',
          title: 'Take Control of Your Finances',
          subtitle:
              'Empower yourself financially with Expenzo! \n \n Our intuitive app makes it easy to track your \n income, expenses, and budget - all in one place',
        ),
        PageViewItem(
          image: 'assets/images/piggybank.png',
          title: 'Budgeting Made Simple',
          subtitle:
              'We help you categorize your spending, identify \n areas to save, and stay on top of your financial \n goals.',
        ),
        PageViewItem(
          image: 'assets/images/bank.png',
          title: 'Categorize, Save, Succeed',
          subtitle:
              'Expenzo helps you organize your expenses, find \n saving opportunities, and reach your goals faster.',
        ),
      ],
    );
  }
}
