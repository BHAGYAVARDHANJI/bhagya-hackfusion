import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class ExpenseEndpoint extends Endpoint {
  Future<Expense> addExpense(Session session, Expense expense) async {
    return await Expense.db.insertRow(session, expense);
  }

  Future<List<Expense>> getExpenses(Session session) async {
    return await Expense.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<void> deleteExpense(Session session, int id) async {
    await Expense.db.deleteWhere(session, where: (t) => t.id.equals(id));
  }
}

