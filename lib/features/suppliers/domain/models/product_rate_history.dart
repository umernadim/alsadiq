class ProductRateRecord {
  final String id;
  final String productName;
  final double quantity; // in Kg or Pcs
  final String unit; // 'Kg', 'Bale', 'MT', 'Pcs'
  final double unitRate; // Rate per unit in USD/PKR
  final double totalAmount;
  final DateTime date;
  final String batchNumber;

  const ProductRateRecord({
    required this.id,
    required this.productName,
    required this.quantity,
    this.unit = 'Kg',
    required this.unitRate,
    required this.totalAmount,
    required this.date,
    required this.batchNumber,
  });
}

class SupplierPaymentRecord {
  final String id;
  final double amount;
  final DateTime date;
  final String paymentMethod; // 'Cheque', 'Bank Transfer', 'Cash'
  final String referenceNumber;
  final String status;

  const SupplierPaymentRecord({
    required this.id,
    required this.amount,
    required this.date,
    required this.paymentMethod,
    required this.referenceNumber,
    required this.status,
  });
}
