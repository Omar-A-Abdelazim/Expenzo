import 'package:expenzo/core/constant.dart';
import 'package:expenzo/core/custome_drawer.dart';
import 'package:expenzo/core/custome_floating_action.dart';
import 'package:expenzo/data/database_helper.dart';
import 'package:expenzo/data/expense_model.dart';
import 'package:expenzo/features/home/product_page_view_body.dart';
import 'package:expenzo/features/home/months_list_view_body.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Expense> expenses = [];
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  late PageController _pageController;
  int _currentMonthIndex = DateTime.now().month - 1;

  @override
  void initState() {
    super.initState();
    _loadExpenses();
    _pageController = PageController(initialPage: _currentMonthIndex);
  }

  void _loadExpenses() async {
    final loadedExpenses = await _dbHelper.getExpenses();
    setState(() {
      expenses = loadedExpenses;
    });
  }

  void addExpense(Expense newExpense) async {
    final id = await _dbHelper.insertExpense(newExpense);
    setState(() {
      final expenseWithId = Expense(
        id: id,
        title: newExpense.title,
        amount: newExpense.amount,
        category: newExpense.category,
        date: newExpense.date,
      );
      expenses.add(expenseWithId);
    });
  }

  void _onMonthSelected(int index) {
    setState(() {
      _currentMonthIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentMonthIndex = index;
    });
  }

  double _calculateTotalForMonth(int monthIndex) {
    final filteredExpenses = expenses.where((expense) {
      return expense.date != null && expense.date!.month == (monthIndex + 1);
    }).toList();
    return filteredExpenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final String dayDate = DateFormat.EEEE().format(DateTime.now());
  final int day = DateTime.now().day;
  final String month = DateFormat.E().format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      body: Stack(
        children: [
          Positioned(
            top: MediaQuery.of(context).size.height * 0.056,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.only(top: 31.0, left: 20, right: 20),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "My expenses :",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "$dayDate, $day $month",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF424242),
                          fontWeight: kSubtitleWeight,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Image.asset(
                      'assets/images/menu.png',
                      height: 28,
                      width: 28,
                    ),
                    onPressed: () {
                      scaffoldKey.currentState?.openDrawer();
                    },
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.19,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                '\$${_calculateTotalForMonth(_currentMonthIndex).toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: kExpenseWeight,
                  color: kMainColor,
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.311,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 0.05 * MediaQuery.of(context).size.height,
                child: MonthsListView(
                  selectedMonthIndex: _currentMonthIndex,
                  onMonthSelected: _onMonthSelected,
                ),
              ),
            ),
          ),
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.4,
            child: ProductPageViewBody(
              expenses: expenses,
              pageController: _pageController,
              onPageChanged: _onPageChanged,
            ),
          ),
        ],
      ),
      drawer: CustomeDrawer(),
      floatingActionButton: FloatingAction(
        scaffoldKey: scaffoldKey,
        onAddExpense: addExpense,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
