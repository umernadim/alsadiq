class TransactionModel {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final bool isCredit;
  final DateTime date;
  final String status;
  final String paymentMethod;
  final String? containerId;

  const TransactionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
    required this.date,
    required this.status,
    required this.paymentMethod,
    this.containerId,
  });
}

class DashboardSummary {
  final double netTreasuryBalance;
  final double ytdProfit;
  final double profitPercentage;
  final double totalPurchasesMetric;
  final double pendingSupplierPayables;
  final double monthlyCompanyExpenses;
  final int activeContainersCount;
  final List<TransactionModel> recentTransactions;

  const DashboardSummary({
    required this.netTreasuryBalance,
    required this.ytdProfit,
    required this.profitPercentage,
    required this.totalPurchasesMetric,
    required this.pendingSupplierPayables,
    required this.monthlyCompanyExpenses,
    required this.activeContainersCount,
    required this.recentTransactions,
  });
}
