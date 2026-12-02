import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_styles.dart';
import '../constants/app_strings.dart';
import '../utils/currency_formatter.dart';

class BalanceCard extends StatelessWidget {
  final double totalBalance;
  final double ytdProfit;
  final double profitPercentage;
  final VoidCallback onAddPurchase;
  final VoidCallback onAddExpense;
  final VoidCallback onRecordPayment;
  final VoidCallback onViewReports;

  const BalanceCard({
    super.key,
    required this.totalBalance,
    required this.ytdProfit,
    required this.profitPercentage,
    required this.onAddPurchase,
    required this.onAddExpense,
    required this.onRecordPayment,
    required this.onViewReports,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.executiveGradient,
        borderRadius: AppDimensions.borderRadius2xl,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryMuted.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background decorative ambient circle
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            right: 40,
            bottom: -50,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(AppDimensions.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: AppDimensions.borderRadiusSm,
                          ),
                          child: const Icon(
                            Icons.account_balance_wallet_outlined,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.sm),
                        Text(
                          AppStrings.totalBalance.toUpperCase(),
                          style: AppStyles.labelSmall.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: AppDimensions.borderRadiusFull,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.trending_up, color: Colors.white, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '+${profitPercentage.toStringAsFixed(1)}%',
                            style: AppStyles.labelSmall.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppDimensions.md),

                // Hero Balance Figure
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    CurrencyFormatter.format(totalBalance),
                    style: AppStyles.currencyHero.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: AppDimensions.sm),

                // YTD Net Profit Subtitle
                Row(
                  children: [
                    Text(
                      '${AppStrings.ytdProfit}: ',
                      style: AppStyles.bodySmall.copyWith(
                        color: Colors.white.withValues(alpha: 0.75),
                      ),
                    ),
                    Text(
                      CurrencyFormatter.format(ytdProfit),
                      style: AppStyles.bodySmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppDimensions.xl),

                // Quick Action Buttons Row
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: AppDimensions.borderRadiusLg,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _QuickActionButton(
                        icon: Icons.add_shopping_cart_rounded,
                        label: AppStrings.addPurchase,
                        onTap: onAddPurchase,
                      ),
                      _QuickActionButton(
                        icon: Icons.receipt_long_rounded,
                        label: AppStrings.addExpense,
                        onTap: onAddExpense,
                      ),
                      _QuickActionButton(
                        icon: Icons.payment_rounded,
                        label: AppStrings.recordPayment,
                        onTap: onRecordPayment,
                      ),
                      _QuickActionButton(
                        icon: Icons.picture_as_pdf_rounded,
                        label: AppStrings.viewReports,
                        onTap: onViewReports,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppDimensions.borderRadiusMd,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(icon, color: Colors.white, size: 18),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppStyles.labelSmall.copyWith(
                color: Colors.white,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
