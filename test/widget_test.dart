import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:expense_app/main.dart';

void main() {
  testWidgets('Expense list screen shows initial expenses', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => ExpensesProvider())],
        child: const ExpenseApp(),
      ),
    );

    // Verify initial expenses are displayed
    expect(find.text('Grocery Run'), findsOneWidget);
    expect(find.text('Netflix Subscription'), findsOneWidget);
    expect(find.text('Bus Fare'), findsOneWidget);
  });

  testWidgets('Total banner displays correct total', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => ExpensesProvider())],
        child: const ExpenseApp(),
      ),
    );

    // 850 + 199 + 45 = 1094.00
    expect(find.text('₱1094.00'), findsOneWidget);
  });

  testWidgets('FAB navigates to Add Expense screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => ExpensesProvider())],
        child: const ExpenseApp(),
      ),
    );

    // Tap the FAB
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // Should be on Add Expense screen
    expect(find.text('➕ Add Expense'), findsOneWidget);
  });
}
