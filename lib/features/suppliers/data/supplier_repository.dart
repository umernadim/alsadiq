import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/product_rate_history.dart';
import '../domain/models/supplier_model.dart';

class SupplierRepository {
  List<SupplierModel> getAllSuppliers() {
    final now = DateTime.now();

    // Base handcrafted suppliers with rich rate history
    final baseSuppliers = <SupplierModel>[
      SupplierModel(
        id: 'SUP-001',
        name: 'Haji Ghulam Rasool & Sons',
        companyName: 'Rasool Cotton Ginners Pvt.',
        phone: '+92 300 8472910',
        email: 'ghulam@rasoolcotton.com',
        location: 'Multan, Industrial Zone',
        totalOutstandingAmount: 24500.00,
        lastPaymentDate: now.subtract(const Duration(days: 3)),
        status: 'Active',
        primaryProduct: 'Raw Cotton Grade-A',
        rateHistory: [
          ProductRateRecord(
            id: 'RH-101',
            productName: 'Raw Cotton Grade-A',
            quantity: 12000,
            unit: 'Kg',
            unitRate: 2.15,
            totalAmount: 25800.00,
            date: now.subtract(const Duration(days: 2)),
            batchNumber: 'BATCH-CTN-881',
          ),
          ProductRateRecord(
            id: 'RH-102',
            productName: 'Raw Cotton Grade-A',
            quantity: 15000,
            unit: 'Kg',
            unitRate: 2.10,
            totalAmount: 31500.00,
            date: now.subtract(const Duration(days: 12)),
            batchNumber: 'BATCH-CTN-845',
          ),
          ProductRateRecord(
            id: 'RH-103',
            productName: 'Cotton Seeds Cake',
            quantity: 8000,
            unit: 'Kg',
            unitRate: 0.95,
            totalAmount: 7600.00,
            date: now.subtract(const Duration(days: 25)),
            batchNumber: 'BATCH-CSC-201',
          ),
        ],
        paymentHistory: [
          SupplierPaymentRecord(
            id: 'PMT-501',
            amount: 20000.00,
            date: now.subtract(const Duration(days: 3)),
            paymentMethod: 'Bank Transfer',
            referenceNumber: 'HBL-FT-9918231',
            status: 'Paid',
          ),
          SupplierPaymentRecord(
            id: 'PMT-502',
            amount: 15000.00,
            date: now.subtract(const Duration(days: 18)),
            paymentMethod: 'Cheque',
            referenceNumber: 'MCB-CHQ-481920',
            status: 'Cleared',
          ),
        ],
      ),
      SupplierModel(
        id: 'SUP-002',
        name: 'Mian Tariq Agro Exporters',
        companyName: 'Tariq Rice Processing Mills',
        phone: '+92 321 4419082',
        email: 'info@tariqagro.com',
        location: 'Gujranwala, GT Road',
        totalOutstandingAmount: 18900.00,
        lastPaymentDate: now.subtract(const Duration(days: 5)),
        status: 'Active',
        primaryProduct: 'Super Basmati Rice 1121',
        rateHistory: [
          ProductRateRecord(
            id: 'RH-201',
            productName: 'Super Basmati Rice 1121',
            quantity: 25000,
            unit: 'Kg',
            unitRate: 1.45,
            totalAmount: 36250.00,
            date: now.subtract(const Duration(days: 4)),
            batchNumber: 'BATCH-RICE-993',
          ),
          ProductRateRecord(
            id: 'RH-202',
            productName: 'Broken Basmati (Tota)',
            quantity: 10000,
            unit: 'Kg',
            unitRate: 0.75,
            totalAmount: 7500.00,
            date: now.subtract(const Duration(days: 16)),
            batchNumber: 'BATCH-RICE-940',
          ),
        ],
        paymentHistory: [
          SupplierPaymentRecord(
            id: 'PMT-601',
            amount: 25000.00,
            date: now.subtract(const Duration(days: 5)),
            paymentMethod: 'Bank Transfer',
            referenceNumber: 'UBL-FT-441092',
            status: 'Paid',
          ),
        ],
      ),
      SupplierModel(
        id: 'SUP-003',
        name: 'Chaudhry Akram Oils & Seeds',
        companyName: 'Chenab Extraction Ltd.',
        phone: '+92 333 5590123',
        email: 'sales@chenabextract.com',
        location: 'Faisalabad, Jhang Road',
        totalOutstandingAmount: 8500.00,
        lastPaymentDate: now.subtract(const Duration(days: 15)),
        status: 'Overdue',
        primaryProduct: 'Natural White Sesame Seeds',
        rateHistory: [
          ProductRateRecord(
            id: 'RH-301',
            productName: 'Natural White Sesame Seeds',
            quantity: 10000,
            unit: 'Kg',
            unitRate: 2.85,
            totalAmount: 28500.00,
            date: now.subtract(const Duration(days: 14)),
            batchNumber: 'BATCH-SSM-112',
          ),
        ],
        paymentHistory: [
          SupplierPaymentRecord(
            id: 'PMT-701',
            amount: 20000.00,
            date: now.subtract(const Duration(days: 15)),
            paymentMethod: 'Cheque',
            referenceNumber: 'ABL-CHQ-993182',
            status: 'Paid',
          ),
        ],
      ),
      SupplierModel(
        id: 'SUP-004',
        name: 'Al-Farooq Packaging Industries',
        companyName: 'Farooq Corrugated & Jute Bags',
        phone: '+92 301 7728190',
        email: 'support@farooqpacking.com',
        location: 'Lahore, Quaid-e-Azam Estate',
        totalOutstandingAmount: 0.00,
        lastPaymentDate: now.subtract(const Duration(days: 1)),
        status: 'Settled',
        primaryProduct: '50Kg Jute Export Sacks',
        rateHistory: [
          ProductRateRecord(
            id: 'RH-401',
            productName: '50Kg Export Jute Sacks',
            quantity: 5000,
            unit: 'Pcs',
            unitRate: 1.20,
            totalAmount: 6000.00,
            date: now.subtract(const Duration(days: 2)),
            batchNumber: 'BATCH-PKG-449',
          ),
        ],
        paymentHistory: [
          SupplierPaymentRecord(
            id: 'PMT-801',
            amount: 6000.00,
            date: now.subtract(const Duration(days: 1)),
            paymentMethod: 'Bank Transfer',
            referenceNumber: 'MEEZAN-FT-10928',
            status: 'Paid',
          ),
        ],
      ),
    ];

    // Generate remaining up to 52 suppliers to fulfill "List of 50+ suppliers" requirement
    final commodityList = [
      'Ginned Cotton Bales',
      'Brown Basmati Rice',
      'Organic Sesame Seeds',
      'Himalayan Rock Salt (Export Grade)',
      'Export Jute Twine & Bags',
      'Guar Gum Powder',
      'Crushed Chili Pods',
      'Kinnow Fresh Mandarins',
      'Refined Canola Meal',
      'Dehydrated Onions Flakes',
    ];

    final locations = [
      'Sargodha', 'Sahiwal', 'Rahim Yar Khan', 'Kasur',
      'Vehari', 'Bahawalpur', 'Hyderabad', 'Sukkur', 'Okara',
    ];

    final names = [
      'Malik Zubair', 'Sheikh Noman', 'Sardar Amanullah', 'Hafiz Bilal',
      'Babar Azam Agro', 'Nawazish Ali Traders', 'Syed Wajahat', 'Chaudhry Imran',
      'Rana Jahangir', 'Kashif Mehmood', 'Usman Ghani Goods', 'Nadeem Enterprise',
      'Zafar Iqbal Agro', 'Arshad Masood Mills', 'Kamran Logistics & Agro',
      'Saadullah Ginning', 'Waqas & Brothers', 'Fahad Commodity Hub',
      'Shahzad Cotton Corporation', 'Tanveer Flour & Grain',
      'Iftikhar Oil Mills', 'Zahid Hussain Traders', 'Mustafa Agro Chem',
      'Amjad Farooq Export Warehousing', 'Qaiser Abbas Commodities',
    ];

    final fullList = List<SupplierModel>.from(baseSuppliers);

    for (int i = 5; i <= 52; i++) {
      final nameIndex = (i - 5) % names.length;
      final commodityIndex = (i - 5) % commodityList.length;
      final locIndex = (i - 5) % locations.length;
      final daysAgo = (i * 2) % 45 + 1;
      final outstanding = (i % 7 == 0)
          ? 0.0
          : (3500.0 + (i * 720.50)).roundToDouble();
      final status = outstanding == 0.0
          ? 'Settled'
          : ((i % 4 == 0) ? 'Overdue' : 'Active');

      final unitRate = (1.10 + (i % 5) * 0.45);
      final qty = (5000 + (i * 350)).toDouble();

      fullList.add(
        SupplierModel(
          id: 'SUP-${i.toString().padLeft(3, '0')}',
          name: '${names[nameIndex]} #$i',
          companyName: '${names[nameIndex]} Commodities Ltd.',
          phone: '+92 300 ${(7000000 + i * 137).toString()}',
          email: 'supplier$i@alsadiqexport.com',
          location: '${locations[locIndex]}, Pakistan',
          totalOutstandingAmount: outstanding,
          lastPaymentDate: now.subtract(Duration(days: daysAgo)),
          status: status,
          primaryProduct: commodityList[commodityIndex],
          rateHistory: [
            ProductRateRecord(
              id: 'RH-$i-1',
              productName: commodityList[commodityIndex],
              quantity: qty,
              unit: (commodityIndex == 4) ? 'Pcs' : 'Kg',
              unitRate: unitRate,
              totalAmount: qty * unitRate,
              date: now.subtract(Duration(days: daysAgo + 2)),
              batchNumber: 'BATCH-GEN-${100 + i}',
            ),
          ],
          paymentHistory: [
            SupplierPaymentRecord(
              id: 'PMT-$i-1',
              amount: (qty * unitRate * 0.7),
              date: now.subtract(Duration(days: daysAgo)),
              paymentMethod: (i % 2 == 0) ? 'Bank Transfer' : 'Cheque',
              referenceNumber: (i % 2 == 0)
                  ? 'FT-PK-${90000 + i}'
                  : 'CHQ-${400000 + i}',
              status: 'Paid',
            ),
          ],
        ),
      );
    }

    return fullList;
  }
}

final supplierRepositoryProvider = Provider<SupplierRepository>((ref) {
  return SupplierRepository();
});

class SupplierSearchState {
  final String searchQuery;
  final String selectedFilter;

  const SupplierSearchState({
    this.searchQuery = '',
    this.selectedFilter = 'All',
  });

  SupplierSearchState copyWith({
    String? searchQuery,
    String? selectedFilter,
  }) {
    return SupplierSearchState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilter: selectedFilter ?? this.selectedFilter,
    );
  }
}

class SupplierSearchNotifier extends Notifier<SupplierSearchState> {
  @override
  SupplierSearchState build() => const SupplierSearchState();

  void updateQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void updateFilter(String filter) {
    state = state.copyWith(selectedFilter: filter);
  }
}

final supplierSearchProvider =
    NotifierProvider<SupplierSearchNotifier, SupplierSearchState>(() {
  return SupplierSearchNotifier();
});

final suppliersListProvider = Provider<List<SupplierModel>>((ref) {
  final repo = ref.watch(supplierRepositoryProvider);
  final all = repo.getAllSuppliers();
  final filterState = ref.watch(supplierSearchProvider);

  return all.where((supplier) {
    // Filter status
    final matchesFilter = switch (filterState.selectedFilter) {
      'Overdue' => supplier.status == 'Overdue',
      'Settled' => supplier.status == 'Settled',
      'Active' => supplier.status == 'Active',
      _ => true,
    };

    if (!matchesFilter) return false;

    // Search query
    if (filterState.searchQuery.trim().isEmpty) return true;
    final query = filterState.searchQuery.toLowerCase();
    return supplier.name.toLowerCase().contains(query) ||
        supplier.companyName.toLowerCase().contains(query) ||
        supplier.primaryProduct.toLowerCase().contains(query) ||
        supplier.location.toLowerCase().contains(query);
  }).toList();
});

final totalOutstandingPayablesProvider = Provider<double>((ref) {
  final suppliers = ref.watch(suppliersListProvider);
  return suppliers.fold(0.0, (sum, item) => sum + item.totalOutstandingAmount);
});
