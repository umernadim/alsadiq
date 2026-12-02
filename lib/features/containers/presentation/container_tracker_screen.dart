import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/status_badge.dart';

class ContainerTrackerScreen extends StatelessWidget {
  const ContainerTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final containers = [
      {
        'id': 'CONT-EXP-4019',
        'destination': 'Hamburg Port, Germany',
        'cargo': 'Raw Cotton 25 MT',
        'purchaseCost': 42000.0,
        'freightCost': 3800.0,
        'expectedRevenue': 56500.0,
        'status': 'IN TRANSIT',
        'eta': '18 Oct 2026',
      },
      {
        'id': 'CONT-EXP-4018',
        'destination': 'Jebel Ali, Dubai UAE',
        'cargo': 'Super Basmati Rice 28 MT',
        'purchaseCost': 36500.0,
        'freightCost': 2400.0,
        'expectedRevenue': 49000.0,
        'status': 'CUSTOMS CLEARED',
        'eta': '10 Oct 2026',
      },
      {
        'id': 'CONT-EXP-4015',
        'destination': 'Qingdao Port, China',
        'cargo': 'Natural White Sesame 20 MT',
        'purchaseCost': 51000.0,
        'freightCost': 4200.0,
        'expectedRevenue': 68200.0,
        'status': 'PAID',
        'eta': 'Delivered',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Export Container Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined),
            tooltip: 'Assign New Container Job',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Assign Container Job dialog triggered'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppDimensions.lg),
        itemCount: containers.length,
        separatorBuilder: (context, index) => const SizedBox(height: AppDimensions.lg),
        itemBuilder: (context, index) {
          final item = containers[index];
          final purchase = item['purchaseCost'] as double;
          final freight = item['freightCost'] as double;
          final revenue = item['expectedRevenue'] as double;
          final netMargin = revenue - (purchase + freight);
          final marginPct = (netMargin / revenue) * 100;

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.directions_boat_filled, color: AppColors.primary, size: 22),
                          const SizedBox(width: 8),
                          Text(
                            item['id'] as String,
                            style: AppStyles.titleMedium.copyWith(
                              fontWeight: FontWeight.w700,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                          ),
                        ],
                      ),
                      StatusBadge.fromStatus(item['status'] as String),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Dest: ${item['destination']} • ETA: ${item['eta']}',
                    style: AppStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Commodity: ${item['cargo']}',
                    style: AppStyles.labelMedium.copyWith(
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
                  ),

                  const SizedBox(height: AppDimensions.md),
                  const Divider(height: 1),
                  const SizedBox(height: AppDimensions.md),

                  // Container Financial Breakdown
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ContainerStat(
                        label: 'Purchase Cost',
                        value: CurrencyFormatter.format(purchase),
                        isDark: isDark,
                      ),
                      _ContainerStat(
                        label: 'Ocean Freight',
                        value: CurrencyFormatter.format(freight),
                        isDark: isDark,
                      ),
                      _ContainerStat(
                        label: 'Projected Net Profit',
                        value: CurrencyFormatter.format(netMargin),
                        valueColor: AppColors.success,
                        badge: '+${marginPct.toStringAsFixed(1)}%',
                        isDark: isDark,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ContainerStat extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final String? badge;
  final bool isDark;

  const _ContainerStat({
    required this.label,
    required this.value,
    this.valueColor,
    this.badge,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.labelSmall.copyWith(
            color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
            fontSize: 10.5,
          ),
        ),
        const SizedBox(height: 2),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: AppStyles.labelMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: valueColor ?? (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: 4),
              Text(
                badge!,
                style: AppStyles.labelSmall.copyWith(
                  color: AppColors.success,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
