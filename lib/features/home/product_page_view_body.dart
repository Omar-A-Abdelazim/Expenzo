import 'package:expenzo/data/expense_model.dart';
import 'package:expenzo/features/home/product_list_view_body.dart';
import 'package:flutter/material.dart';

class ProductPageViewBody extends StatefulWidget {
  const ProductPageViewBody({
    super.key,
    required this.expenses,
    required this.pageController,
    required this.onPageChanged,
  });

  final List<Expense> expenses;
  final PageController pageController;
  final Function(int) onPageChanged;

  @override
  State<ProductPageViewBody> createState() => _ProductPageViewBodyState();
}

class _ProductPageViewBodyState extends State<ProductPageViewBody> {
  List<Expense> _getExpensesForMonth(int monthIndex) {
    return widget.expenses.where((expense) {
      return expense.date != null && expense.date!.month == (monthIndex + 1);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: widget.pageController,
      itemCount: 12,
      onPageChanged: widget.onPageChanged,
      itemBuilder: (context, index) {
        final filteredExpenses = _getExpensesForMonth(index);
        return ProductListViewBody(expenses: filteredExpenses);
      },
    );
  }
}
