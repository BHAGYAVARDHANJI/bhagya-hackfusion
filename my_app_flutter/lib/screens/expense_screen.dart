import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';
import '../client.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final _title = TextEditingController();
  final _amount = TextEditingController();
  String _category = 'Food';
  List<Expense> _expenses = [];
  bool _loading = true;
  String? _error;

  static const _categories = ['Food', 'Travel', 'Shopping', 'Bills', 'Other'];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final list = await client.expense.getExpenses();
      setState(() {
        _expenses = list;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _add() async {
    final amount = double.tryParse(_amount.text);
    if (_title.text.trim().isEmpty || amount == null) return;
    await client.expense.addExpense(
      Expense(
        title: _title.text.trim(),
        amount: amount,
        category: _category,
        createdAt: DateTime.now(),
      ),
    );
    _title.clear();
    _amount.clear();
    await _load();
  }

  Future<void> _delete(int id) async {
    await client.expense.deleteExpense(id);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final total = _expenses.fold<double>(0, (s, e) => s + e.amount);
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: TextStyle(fontSize: 18)),
                    Text(
                      '\u20B9${total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _amount,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Amount',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _category,
                  items: _categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _category = v!),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: _add, child: const Text('Add')),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                  ? Center(child: Text('Error: $_error'))
                  : ListView.builder(
                      itemCount: _expenses.length,
                      itemBuilder: (context, i) {
                        final e = _expenses[i];
                        return ListTile(
                          title: Text(e.title),
                          subtitle: Text(e.category),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('\u20B9${e.amount.toStringAsFixed(2)}'),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => _delete(e.id!),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
