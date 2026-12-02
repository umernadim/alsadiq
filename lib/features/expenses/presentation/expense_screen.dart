import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';

class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final now = DateTime.now();

    final categories = [
      {'title': 'Ocean Freight & Port Dues', 'amount': 18400.0, 'icon': Icons.sailing, 'color': AppColors.secondary},
      {'title': 'Terminal Rent & Warehousing', 'amount': 5200.0, 'icon': Icons.warehouse_outlined, 'color': AppColors.primary},
      {'title': 'Operations & Staff Salaries', 'amount': 7800.0, 'icon': Icons.badge_outlined, 'color': AppColors.chequeAccent},
      {'title': 'Fumigation & Phytosanitary', 'amount': 1650.0, 'icon': Icons.biotech_outlined, 'color': AppColors.warning},
    ];

    final expensesList = [
      {
        'title': 'Port Qasim Terminal Berth Charges',
        'category': 'Ocean Freight & Port Dues',
        'amount': 3800.00,
        'date': now.subtract(const Duration(hours: 14)),
      },
      {
        'title': 'Monthly Warehouse Rent (Multan Hub)',
        'category': 'Terminal Rent & Warehousing',
        'amount': 2500.00,
        'date': now.subtract(const Duration(days: 2)),
      },
      {
        'title': 'Export Quality Inspection Certificate',
        'category': 'Fumigation & Phytosanitary',
        'amount': 450.00,
        'date': now.subtract(const Duration(days: 4)),
      },
      {
        'title': 'Ginning Plant Technical Maintenance',
        'category': 'Operations & Staff Salaries',
        'amount': 1200.00,
        'date': now.subtract(const Duration(days: 5)),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Operational Expenses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            tooltip: 'Add Expense Voucher',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Add Expense Voucher form triggered'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.lg),
        children: [
          // Total Monthly Outflow Banner
          Container(
            padding: const EdgeInsets.all(AppDimensions.lg),
            decoration: BoxDecoration(
              gradient: AppColors.darkCardGradient,
              borderRadius: AppDimensions.borderRadiusLg,
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TOTAL MONTHLY OPEX',
                      style: AppStyles.labelSmall.copyWith(
                        color: AppColors.textTertiaryDark,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      CurrencyFormatter.format(33050.00),
                      style: AppStyles.currencyCard.copyWith(color: Colors.white),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.2),
                    borderRadius: AppDimensions.borderRadiusSm,
                  ),
                  child: Text(
                    'Budget: 74% Used',
                    style: AppStyles.labelSmall.copyWith(
                      color: const Color(0xFFFCA5A5),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.xl),

          Text(
            'Expense Categories',
            style: AppStyles.titleMedium.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.md),

          // Categories Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppDimensions.md,
              mainAxisSpacing: AppDimensions.md,
              childAspectRatio: 1.4,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              final catColor = cat['color'] as Color;

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: catColor.withValues(alpha: 0.15),
                          borderRadius: AppDimensions.borderRadiusSm,
                        ),
                        child: Icon(cat['icon'] as IconData, size: 18, color: catColor),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cat['title'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppStyles.bodySmall.copyWith(
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            CurrencyFormatter.format(cat['amount'] as double),
                            style: AppStyles.labelLarge.copyWith(
                              fontWeight: FontWeight.w700,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: AppDimensions.xl),

          Text(
            'Recent Expense Entries',
            style: AppStyles.titleMedium.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.sm),

          ...expensesList.map((exp) => Card(
                margin: const EdgeInsets.only(bottom: AppDimensions.sm),
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.12),
                      borderRadius: AppDimensions.borderRadiusSm,
                    ),
                    child: const Icon(Icons.arrow_upward_rounded, color: AppColors.error, size: 18),
                  ),
                  title: Text(
                    exp['title'] as String,
                    style: AppStyles.titleMedium.copyWith(fontSize: 14),
                  ),
                  subtitle: Text(
                    '${exp['category']} • ${DateFormatter.shortDate(exp['date'] as DateTime)}',
                    style: AppStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  trailing: Text(
                    '-${CurrencyFormatter.format(exp['amount'] as double)}',
                    style: AppStyles.labelLarge.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.error,
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
