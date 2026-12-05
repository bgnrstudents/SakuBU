abstract final class WalletType {
  static const operational = 'OPERATIONAL';
  static const selfReward = 'SELF_REWARD';
  static const savings = 'SAVINGS';
  static const academic = 'ACADEMIC';
}

abstract final class CycleStatus {
  static const active = 'ACTIVE';
  static const closed = 'CLOSED';
}

abstract final class DebtStatus {
  static const unpaid = 'UNPAID';
  static const paid = 'PAID';
}

abstract final class TransactionType {
  static const expense = 'EXPENSE';
  static const expenseUndo = 'EXPENSE_UNDO';
  static const drip = 'DRIP';
  static const sweep = 'SWEEP';
  static const debtBorrow = 'DEBT_BORROW';
  static const debtRepay = 'DEBT_REPAY';
}
