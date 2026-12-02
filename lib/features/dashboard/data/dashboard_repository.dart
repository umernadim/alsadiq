import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/transaction_model.dart';

class DashboardRepository {
  DashboardSummary getDashboardSummary() {
    final now = DateTime.now();

    final transactions = [
      TransactionModel(
        id: 'TXN-9021',
        title: 'Al-Madina Agro Industries',
        subtitle: 'Raw Cotton Grade-A (25,000 Kg)',
        amount: 32500.00,
        isCredit: false,
        date: now.subtract(const Duration(hours: 2)),
        status: 'PAID',
        paymentMethod: 'Bank Transfer',
        containerId: 'CONT-EXP-4019',
      ),
      TransactionModel(
        id: 'TXN-9022',
        title: 'Rotterdam Terminal Port Dues',
        subtitle: 'Container Freight Clearance Fee',
        amount: 4850.00,
        isCredit: false,
        date: now.subtract(const Duration(hours: 5)),
        status: 'PAID',
        paymentMethod: 'Bank Transfer',
        containerId: 'CONT-EXP-4018',
      ),
      TransactionModel(
        id: 'TXN-9023',
        title: 'EuroGulf Commodities Corp.',
        subtitle: 'LC Settlement Export Rice (Super Basmati)',
        amount: 88400.00,
        isCredit: true,
        date: now.subtract(const Duration(days: 1)),
        status: 'PAID',
        paymentMethod: 'Wire Transfer',
        containerId: 'CONT-EXP-4012',
      ),
      TransactionModel(
        id: 'TXN-9024',
        title: 'Khyber Ginning & Press Mills',
        subtitle: 'Ginned Bales Lot #772 - Cheque #49281',
        amount: 19200.00,
        isCredit: false,
        date: now.subtract(const Duration(days: 1, hours: 4)),
        status: 'CHEQUE',
        paymentMethod: 'Cheque',
        containerId: 'CONT-EXP-4019',
      ),
      TransactionModel(
        id: 'TXN-9025',
        title: 'Hapag-Lloyd Line Ocean Freight',
        subtitle: '4x40ft High Cube Ocean Booking',
        amount: 9800.00,
        isCredit: false,
        date: now.subtract(const Duration(days: 2)),
        status: 'PENDING',
        paymentMethod: 'Bank Transfer',
        containerId: 'CONT-EXP-4020',
      ),
      TransactionModel(
        id: 'TXN-9026',
        title: 'Singapore Global Trade FZE',
        subtitle: 'Advance Remittance Sesame Seeds Batch-4',
        amount: 45000.00,
        isCredit: true,
        date: now.subtract(const Duration(days: 3)),
        status: 'PAID',
        paymentMethod: 'Wire Transfer',
        containerId: 'CONT-EXP-4015',
      ),
      TransactionModel(
        id: 'TXN-9027',
        title: 'Punjab Warehousing & Fumigation',
        subtitle: 'Customs Phytosanitary Certification & Storage',
        amount: 2150.00,
        isCredit: false,
        date: now.subtract(const Duration(days: 4)),
        status: 'CASH',
        paymentMethod: 'Cash',
      ),
    ];

    return DashboardSummary(
      netTreasuryBalance: 428750.80,
      ytdProfit: 142600.00,
      profitPercentage: 24.8,
      totalPurchasesMetric: 1850.50, // Metric Tons
      pendingSupplierPayables: 68420.00,
      monthlyCompanyExpenses: 14200.00,
      activeContainersCount: 14,
      recentTransactions: transactions,
    );
  }
}

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository();
});

final dashboardSummaryProvider = Provider<DashboardSummary>((ref) {
  final repo = ref.watch(dashboardRepositoryProvider);
  return repo.getDashboardSummary();
});
