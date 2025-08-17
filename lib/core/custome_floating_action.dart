import 'package:expenzo/core/constant.dart';
import 'package:flutter/material.dart';
import 'package:expenzo/features/bottomSheet/bottom_sheet.dart';
import 'package:expenzo/data/expense_model.dart';

class FloatingAction extends StatefulWidget {
  const FloatingAction({
    super.key,
    required this.scaffoldKey,
    required this.onAddExpense,
  });
  final GlobalKey<ScaffoldState> scaffoldKey;
  final Function(Expense) onAddExpense;

  @override
  State<FloatingAction> createState() => _FloatingActionState();
}

class _FloatingActionState extends State<FloatingAction> {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      onPressed: () {
        showModalBottomSheet<Expense>(
          context: context,
          builder: (context) {
            return const BottomSheetScreen();
          },
        ).then((newExpense) {
          if (newExpense != null) {
            widget.onAddExpense(newExpense);
          }
        });
      },
      backgroundColor: kMainColor,
      child: const Icon(Icons.add),
    );
  }
}
