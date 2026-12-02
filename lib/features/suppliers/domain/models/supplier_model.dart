import 'product_rate_history.dart';

class SupplierModel {
  final String id;
  final String name;
  final String companyName;
  final String phone;
  final String email;
  final String location;
  final double totalOutstandingAmount;
  final DateTime lastPaymentDate;
  final String status;
  final String primaryProduct;
  final List<ProductRateRecord> rateHistory;
  final List<SupplierPaymentRecord> paymentHistory;

  const SupplierModel({
    required this.id,
    required this.name,
    required this.companyName,
    required this.phone,
    required this.email,
    required this.location,
    required this.totalOutstandingAmount,
    required this.lastPaymentDate,
    required this.status,
    required this.primaryProduct,
    required this.rateHistory,
    required this.paymentHistory,
  });

  SupplierModel copyWith({
    String? id,
    String? name,
    String? companyName,
    String? phone,
    String? email,
    String? location,
    double? totalOutstandingAmount,
    DateTime? lastPaymentDate,
    String? status,
    String? primaryProduct,
    List<ProductRateRecord>? rateHistory,
    List<SupplierPaymentRecord>? paymentHistory,
  }) {
    return SupplierModel(
      id: id ?? this.id,
      name: name ?? this.name,
      companyName: companyName ?? this.companyName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      location: location ?? this.location,
      totalOutstandingAmount: totalOutstandingAmount ?? this.totalOutstandingAmount,
      lastPaymentDate: lastPaymentDate ?? this.lastPaymentDate,
      status: status ?? this.status,
      primaryProduct: primaryProduct ?? this.primaryProduct,
      rateHistory: rateHistory ?? this.rateHistory,
      paymentHistory: paymentHistory ?? this.paymentHistory,
    );
  }
}
