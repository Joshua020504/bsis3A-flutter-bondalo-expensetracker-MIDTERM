import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> _expenses = [];
  bool _isLoading = false;
  String _apiMessage = '';

  List<Expense> get expenses => _expenses;
  bool get isLoading => _isLoading;
  String get apiMessage => _apiMessage;

  double get totalAmount => _expenses.fold(0, (sum, e) => sum + e.amount);

  ExpenseProvider() {
    loadExpenses();
  }

  Future<void> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('expenses') ?? [];
    _expenses = data.map((e) => Expense.fromMap(jsonDecode(e))).toList();
    notifyListeners();
  }

  Future<void> _saveExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _expenses.map((e) => jsonEncode(e.toMap())).toList();
    await prefs.setStringList('expenses', data);
  }

  void addExpense(Expense expense) {
    _expenses.insert(0, expense);
    _saveExpenses();
    notifyListeners();
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    _saveExpenses();
    notifyListeners();
  }

  Future<void> fetchApiTip() async {
    _isLoading = true;
    _apiMessage = '';
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _apiMessage = '💡 Tip: ${data['title']}';
      } else {
        _apiMessage = '⚠️ Could not load tip. Try again later.';
      }
    } catch (e) {
      _apiMessage = '⚠️ No internet connection.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
