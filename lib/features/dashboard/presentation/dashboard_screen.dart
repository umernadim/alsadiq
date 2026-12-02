import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/balance_card.dart';
import '../../../core/widgets/metric_card.dart';
import '../../../core/widgets/transaction_tile.dart';
import '../data/dashboard_repository.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  void _showQuickActionDialog(BuildContext context, String actionTitle) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            left: AppDimensions.lg,
            right: AppDimensions.lg,
            top: AppDimensions.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                actionTitle,
                style: AppStyles.headlineMedium.copyWith(
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Quick enterprise workflow trigger for executive inventory operations.',
                style: AppStyles.bodyMedium.copyWith(
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 24),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: AppDimensions.borderRadiusMd,
                  ),
                  child: const Icon(Icons.bolt_rounded, color: AppColors.primary),
                ),
                title: Text(
                  'Launch Form Modal',
                  style: AppStyles.titleMedium.copyWith(
                    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                  ),
                ),
                subtitle: const Text('Auto-syncs ledger and notifies accounting'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Processing "$actionTitle" request...'),
                      backgroundColor: AppColors.primary,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final summary = ref.watch(dashboardSummaryProvider);
    final currentThemeMode = ref.watch(themeModeProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Executive Header AppBar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppDimensions.lg,
                  AppDimensions.md,
                  AppDimensions.lg,
                  AppDimensions.md,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Executive Profile Avatar & Greeting
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: AppColors.executiveGradient,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.4),
                              width: 1.5,
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'AS',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppDimensions.md),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.greetingBoss,
                              style: AppStyles.titleMedium.copyWith(
                                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              AppStrings.portfolioSummary,
                              style: AppStyles.bodySmall.copyWith(
                                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Theme Toggle & Notification Badges
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            ref.read(themeModeProvider.notifier).toggleTheme();
                          },
                          tooltip: 'Toggle Theme',
                          icon: Icon(
                            currentThemeMode == ThemeMode.dark ||
                                    (currentThemeMode == ThemeMode.system && isDark)
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode_outlined,
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                          ),
                        ),
                        Stack(
                          children: [
                            IconButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('No unread regulatory notifications.'),
                                    backgroundColor: AppColors.primary,
                                  ),
                                );
                              },
                              icon: Icon(
                                Icons.notifications_none_rounded,
                                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                              ),
                            ),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Hero Executive Balance Card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.lg),
                child: BalanceCard(
                  totalBalance: summary.netTreasuryBalance,
                  ytdProfit: summary.ytdProfit,
                  profitPercentage: summary.profitPercentage,
                  onAddPurchase: () => _showQuickActionDialog(context, AppStrings.addPurchase),
                  onAddExpense: () => _showQuickActionDialog(context, AppStrings.addExpense),
                  onRecordPayment: () => _showQuickActionDialog(context, AppStrings.recordPayment),
                  onViewReports: () => _showQuickActionDialog(context, AppStrings.viewReports),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppDimensions.xl)),

            // Summary Metrics 2x2 Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.lg),
              sliver: SliverGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: AppDimensions.md,
                crossAxisSpacing: AppDimensions.md,
                childAspectRatio: 1.15,
                children: [
                  MetricCard(
                    title: AppStrings.totalPurchases,
                    value: CurrencyFormatter.formatQuantity(summary.totalPurchasesMetric, 'MT'),
                    icon: Icons.inventory_2_outlined,
                    accentColor: AppColors.primary,
                    trendText: '+18.4%',
                    isPositiveTrend: true,
                    subtitle: 'This Fiscal Year',
                  ),
                  MetricCard(
                    title: AppStrings.pendingPayables,
                    value: CurrencyFormatter.format(summary.pendingSupplierPayables),
                    icon: Icons.pending_actions_outlined,
                    accentColor: AppColors.warning,
                    trendText: '-4.2%',
                    isPositiveTrend: true,
                    subtitle: 'Due next 14 days',
                  ),
                  MetricCard(
                    title: AppStrings.monthlyExpenses,
                    value: CurrencyFormatter.format(summary.monthlyCompanyExpenses),
                    icon: Icons.account_balance_outlined,
                    accentColor: AppColors.secondary,
                    trendText: '+2.1%',
                    isPositiveTrend: false,
                    subtitle: 'Ops & Terminal dues',
                  ),
                  MetricCard(
                    title: AppStrings.activeContainers,
                    value: '${summary.activeContainersCount} Units',
                    icon: Icons.directions_boat_filled_outlined,
                    accentColor: AppColors.bankTransferAccent,
                    trendText: 'On Schedule',
                    isPositiveTrend: true,
                    subtitle: 'Customs cleared: 9',
                  ),
                ],
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppDimensions.xxl)),

            // Recent Transactions Section Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.lg),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.recentTransactions,
                      style: AppStyles.titleLarge.copyWith(
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening full transaction audit log...'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      },
                      child: Text(
                        AppStrings.viewAll,
                        style: AppStyles.labelMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppDimensions.xs)),

            // Recent Transactions List
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppDimensions.lg,
                0,
                AppDimensions.lg,
                AppDimensions.xxxl,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final txn = summary.recentTransactions[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppDimensions.md),
                      child: TransactionTile(
                        title: txn.title,
                        subtitle: txn.subtitle,
                        date: txn.date,
                        amount: txn.amount,
                        isCredit: txn.isCredit,
                        status: txn.status,
                        paymentMethod: txn.paymentMethod,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Voucher: ${txn.id} • ${txn.paymentMethod}'),
                              backgroundColor: AppColors.primary,
                            ),
                          );
                        },
                      ),
                    );
                  },
                  childCount: summary.recentTransactions.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
