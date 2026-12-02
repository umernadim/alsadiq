import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/theme/theme_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _biometricsEnabled = true;
  bool _pushNotifications = true;
  bool _autoSyncLedger = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentTheme = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Executive Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.lg),
        children: [
          // Profile Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.lg),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: AppColors.executiveGradient,
                      borderRadius: AppDimensions.borderRadiusMd,
                    ),
                    child: const Center(
                      child: Text(
                        'AS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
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
                          'Muhammad Umer Al-Sadiq',
                          style: AppStyles.titleMedium.copyWith(
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Chief Executive & Managing Director',
                          style: AppStyles.bodySmall.copyWith(
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.15),
                            borderRadius: AppDimensions.borderRadiusSm,
                          ),
                          child: Text(
                            'ADMIN • ENTERPRISE TIER',
                            style: AppStyles.labelSmall.copyWith(
                              color: AppColors.primary,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppDimensions.xl),

          // Visual & Theming Section
          Text(
            'Visual & Theming',
            style: AppStyles.titleMedium.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.sm),

          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      borderRadius: AppDimensions.borderRadiusSm,
                    ),
                    child: Icon(
                      isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  title: const Text('Dark Mode'),
                  subtitle: Text(
                    isDark ? 'Premium deep navy slate theme' : 'Crisp off-white theme',
                    style: AppStyles.bodySmall,
                  ),
                  value: currentTheme == ThemeMode.dark ||
                      (currentTheme == ThemeMode.system && isDark),
                  onChanged: (val) {
                    ref.read(themeModeProvider.notifier).setThemeMode(
                          val ? ThemeMode.dark : ThemeMode.light,
                        );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.xl),

          // Security & Auth Section
          Text(
            'Security & Authentication',
            style: AppStyles.titleMedium.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.sm),

          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.15),
                      borderRadius: AppDimensions.borderRadiusSm,
                    ),
                    child: const Icon(Icons.fingerprint_rounded, color: AppColors.secondary, size: 20),
                  ),
                  title: const Text('Biometric / Face ID Login'),
                  subtitle: const Text('Prompt for Face ID on executive unlock', style: AppStyles.bodySmall),
                  value: _biometricsEnabled,
                  onChanged: (val) => setState(() => _biometricsEnabled = val),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.15),
                      borderRadius: AppDimensions.borderRadiusSm,
                    ),
                    child: const Icon(Icons.sync_rounded, color: AppColors.warning, size: 20),
                  ),
                  title: const Text('Auto-Sync Offline Ledgers'),
                  subtitle: const Text('Reconcile local entries upon network reconnect', style: AppStyles.bodySmall),
                  value: _autoSyncLedger,
                  onChanged: (val) => setState(() => _autoSyncLedger = val),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.15),
                      borderRadius: AppDimensions.borderRadiusSm,
                    ),
                    child: const Icon(Icons.notifications_active_outlined, color: AppColors.info, size: 20),
                  ),
                  title: const Text('Executive Push Alerts'),
                  subtitle: const Text('Instant alerts on clearance and large transfers', style: AppStyles.bodySmall),
                  value: _pushNotifications,
                  onChanged: (val) => setState(() => _pushNotifications = val),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.xl),

          // Export & Reports Section
          Text(
            'Export Data & Backups',
            style: AppStyles.titleMedium.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.sm),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.15),
                      borderRadius: AppDimensions.borderRadiusSm,
                    ),
                    child: const Icon(Icons.picture_as_pdf_outlined, color: AppColors.error, size: 20),
                  ),
                  title: const Text('Export All Ledgers (PDF)'),
                  subtitle: const Text('Formatted audited fiscal year statement', style: AppStyles.bodySmall),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Compiling PDF audit ledger...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.15),
                      borderRadius: AppDimensions.borderRadiusSm,
                    ),
                    child: const Icon(Icons.table_chart_outlined, color: AppColors.success, size: 20),
                  ),
                  title: const Text('Export Excel Sheet (.xlsx)'),
                  subtitle: const Text('Raw transactions, container batch & supplier sheets', style: AppStyles.bodySmall),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Exporting Excel workbook...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
