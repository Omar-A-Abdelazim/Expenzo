import 'package:expenzo/data/database_helper.dart';
import 'package:flutter/material.dart';
import 'package:expenzo/data/expense_model.dart';
import 'package:expenzo/features/bottomSheet/bottom_sheet.dart';
import 'package:intl/intl.dart';

class ProductListViewBody extends StatefulWidget {
  const ProductListViewBody({super.key, required this.expenses});

  final List<Expense> expenses;

  @override
  State<ProductListViewBody> createState() => _ListViewBodyState();
}

class _ListViewBodyState extends State<ProductListViewBody> {
  String getDueText(DateTime? date) {
    if (date == null) return 'No date';
    final now = DateTime.now();
    final difference = date.difference(now);

    if (difference.isNegative) {
      final daysOverdue = difference.inDays.abs();
      if (daysOverdue >= 1) {
        return 'Overdue by $daysOverdue day${daysOverdue > 1 ? 's' : ''}';
      } else {
        final hoursOverdue = difference.inHours.abs();
        return 'Overdue by $hoursOverdue hour${hoursOverdue > 1 ? 's' : ''}';
      }
    } else {
      if (difference.inDays >= 1) {
        return 'Due in ${difference.inDays} day${difference.inDays > 1 ? 's' : ''}';
      } else {
        return 'Due in ${difference.inHours} hour${difference.inHours > 1 ? 's' : ''}';
      }
    }
  }

  String getCategoryImage(String category) {
    switch (category) {
      case 'Drink':
        return 'assets/images/drink.png';
      case 'Food':
        return 'assets/images/food.png';
      case 'Transportation':
        return 'assets/images/transportation.png';
      case 'Pets':
        return 'assets/images/pets.png';
      default:
        return 'assets/images/default.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: widget.expenses.isEmpty
          ? const Center(child: Text('No expenses this month'))
          : ListView.builder(
              itemCount: widget.expenses.length,
              itemBuilder: (context, index) {
                final expense = widget.expenses[index];
                return Dismissible(
                  key: Key(expense.id.toString()),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Text(
                      'Delete',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  secondaryBackground: Container(
                    color: Colors.blue,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Text(
                      'Edit',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  onDismissed: (direction) async {
                    if (direction == DismissDirection.startToEnd) {
                      // Delete
                      final id = expense.id;
                      setState(() {
                        widget.expenses.removeAt(index);
                      });
                      if (id != null) {
                        await DatabaseHelper.instance.deleteExpense(id);
                      }
                    }
                  },
                  confirmDismiss: (direction) async {
                    if (direction == DismissDirection.endToStart) {
                      // Edit
                      final result = await showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return BottomSheetScreen(
                            expense: expense,
                            index: index,
                          );
                        },
                      );
                      if (result != null && result is Map<String, dynamic>) {
                        final updatedExpense = result['expense'] as Expense;
                        final expenseIndex = result['index'] as int;
                        setState(() {
                          widget.expenses[expenseIndex] = updatedExpense;
                        });
                        await DatabaseHelper.instance.updateExpense(
                          updatedExpense,
                        );
                      }
                      return false;
                    }
                    return true;
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: ListTile(
                      trailing: Text(
                        '\$${expense.amount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.green,
                        ),
                      ),
                      leading: Image.asset(
                        getCategoryImage(expense.category),
                        width: 40,
                        height: 40,
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            expense.date != null
                                ? DateFormat('dd/MM/yyyy').format(expense.date!)
                                : 'No date',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            expense.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
