import 'package:flutter/material.dart';
import 'package:expenzo/core/constant.dart';

class MonthsListView extends StatelessWidget {
  final int selectedMonthIndex;
  final Function(int) onMonthSelected;

  MonthsListView({
    super.key,
    required this.selectedMonthIndex,
    required this.onMonthSelected,
  });

  final List<String> months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: months.length,
      itemBuilder: (context, index) {
        Color containerColor;
        Color textColor;
        if (index == selectedMonthIndex) {
          containerColor = kMainColor;
          textColor = Colors.white;
        } else if (index < selectedMonthIndex) {
          containerColor = kSecondaryColor;
          textColor = Color(0xFF616161);
        } else {
          containerColor = kMonthsAfter;
          textColor = Color(0xFF9E9E9E);
        }

        return GestureDetector(
          onTap: () {
            onMonthSelected(index);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            width: 80,
            height: 23,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
              color: containerColor,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Center(
              child: Text(
                months[index],
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
