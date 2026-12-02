import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/models/supplier_model.dart';

class SupplierDetailSheet extends StatelessWidget {
  final SupplierModel supplier;

  const SupplierDetailSheet({super.key, required this.supplier});

  static void show(BuildContext context, SupplierModel supplier) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => SupplierDetailSheet(supplier: supplier),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppDimensions.radius2xl)),
          ),
          child: Column(
            children: [
              // Drag Handle
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 48,
                height: 5,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  borderRadius: AppDimensions.borderRadiusFull,
                ),
              ),

              // Content List
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.lg),
                  children: [
                    // Header Card
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: isDark ? 0.2 : 0.1),
                            borderRadius: AppDimensions.borderRadiusMd,
                          ),
                          child: Center(
                            child: Text(
                              supplier.name.substring(0, 1).toUpperCase(),
                              style: AppStyles.headlineMedium.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppDimensions.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                supplier.name,
                                style: AppStyles.titleLarge.copyWith(
                                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                supplier.companyName,
                                style: AppStyles.bodySmall.copyWith(
                                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    size: 13,
                                    color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    supplier.location,
                                    style: AppStyles.bodySmall.copyWith(
                                      color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        StatusBadge.fromStatus(supplier.status),
                      ],
                    ),

                    const SizedBox(height: AppDimensions.lg),

                    // Balance Overview Card
                    Container(
                      padding: const EdgeInsets.all(AppDimensions.md),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF132338) : const Color(0xFFF1F5F9),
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
                                AppStrings.netPayable.toUpperCase(),
                                style: AppStyles.labelSmall.copyWith(
                                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                CurrencyFormatter.format(supplier.totalOutstandingAmount),
                                style: AppStyles.currencyCard.copyWith(
                                  color: supplier.totalOutstandingAmount > 0
                                      ? AppColors.error
                                      : AppColors.success,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                AppStrings.lastPayment.toUpperCase(),
                                style: AppStyles.labelSmall.copyWith(
                                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                DateFormatter.shortDate(supplier.lastPaymentDate),
                                style: AppStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppDimensions.xl),

                    // Section 1: Exact Product Rate History
                    Row(
                      children: [
                        const Icon(Icons.history_rounded, size: 20, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          AppStrings.rateHistory,
                          style: AppStyles.titleMedium.copyWith(
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.sm),

                    if (supplier.rateHistory.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppDimensions.md),
                        child: Text(
                          'No historical rate entries for this supplier.',
                          style: AppStyles.bodySmall.copyWith(
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                      )
                    else
                      ...supplier.rateHistory.map((rate) => Container(
                            margin: const EdgeInsets.only(bottom: AppDimensions.sm),
                            padding: const EdgeInsets.all(AppDimensions.md),
                            decoration: BoxDecoration(
                              color: theme.scaffoldBackgroundColor,
                              borderRadius: AppDimensions.borderRadiusMd,
                              border: Border.all(
                                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                                width: 0.8,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      rate.productName,
                                      style: AppStyles.labelLarge.copyWith(
                                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      DateFormatter.shortDate(rate.date),
                                      style: AppStyles.bodySmall.copyWith(
                                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppStrings.commodityRate,
                                          style: AppStyles.bodySmall.copyWith(
                                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                          ),
                                        ),
                                        Text(
                                          '${CurrencyFormatter.format(rate.unitRate)} / ${rate.unit}',
                                          style: AppStyles.labelMedium.copyWith(
                                            color: AppColors.primary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          AppStrings.quantity,
                                          style: AppStyles.bodySmall.copyWith(
                                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                          ),
                                        ),
                                        Text(
                                          CurrencyFormatter.formatQuantity(rate.quantity, rate.unit),
                                          style: AppStyles.labelMedium.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          AppStrings.totalBatchAmount,
                                          style: AppStyles.bodySmall.copyWith(
                                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                          ),
                                        ),
                                        Text(
                                          CurrencyFormatter.format(rate.totalAmount),
                                          style: AppStyles.labelLarge.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )),

                    const SizedBox(height: AppDimensions.lg),

                    // Section 2: Payment History (Cheque vs Bank Transfer)
                    Row(
                      children: [
                        const Icon(Icons.account_balance_rounded, size: 20, color: AppColors.secondary),
                        const SizedBox(width: 8),
                        Text(
                          AppStrings.paymentHistory,
                          style: AppStyles.titleMedium.copyWith(
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.sm),

                    if (supplier.paymentHistory.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppDimensions.md),
                        child: Text(
                          'No payment transactions recorded yet.',
                          style: AppStyles.bodySmall.copyWith(
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                      )
                    else
                      ...supplier.paymentHistory.map((pmt) => Container(
                            margin: const EdgeInsets.only(bottom: AppDimensions.sm),
                            padding: const EdgeInsets.all(AppDimensions.md),
                            decoration: BoxDecoration(
                              color: theme.scaffoldBackgroundColor,
                              borderRadius: AppDimensions.borderRadiusMd,
                              border: Border.all(
                                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                                width: 0.8,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: (pmt.paymentMethod == 'Cheque'
                                            ? AppColors.chequeAccent
                                            : AppColors.bankTransferAccent)
                                        .withValues(alpha: 0.15),
                                    borderRadius: AppDimensions.borderRadiusSm,
                                  ),
                                  child: Icon(
                                    pmt.paymentMethod == 'Cheque'
                                        ? Icons.receipt_outlined
                                        : Icons.account_balance_outlined,
                                    size: 18,
                                    color: pmt.paymentMethod == 'Cheque'
                                        ? AppColors.chequeAccent
                                        : AppColors.bankTransferAccent,
                                  ),
                                ),
                                const SizedBox(width: AppDimensions.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        pmt.paymentMethod,
                                        style: AppStyles.labelMedium.copyWith(
                                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Ref: ${pmt.referenceNumber} • ${DateFormatter.shortDate(pmt.date)}',
                                        style: AppStyles.bodySmall.copyWith(
                                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      CurrencyFormatter.format(pmt.amount),
                                      style: AppStyles.labelLarge.copyWith(
                                        color: AppColors.success,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    StatusBadge.fromStatus(pmt.status),
                                  ],
                                ),
                              ],
                            ),
                          )),

                    const SizedBox(height: AppDimensions.xl),

                    // Actions
                    PrimaryButton(
                      text: AppStrings.downloadLedgerStatement,
                      icon: Icons.picture_as_pdf_outlined,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Generating PDF Ledger for ${supplier.name}...'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: AppDimensions.md),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
