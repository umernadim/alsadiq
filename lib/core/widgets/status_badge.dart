import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_styles.dart';

enum StatusType {
  paid,
  pending,
  cheque,
  bankTransfer,
  cash,
  inTransit,
  customsCleared,
  overdue,
  neutral,
}

class StatusBadge extends StatelessWidget {
  final String label;
  final StatusType type;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.label,
    required this.type,
    this.icon,
  });

  factory StatusBadge.fromStatus(String status) {
    final lower = status.toLowerCase();
    if (lower.contains('paid') || lower.contains('settled') || lower.contains('cleared')) {
      return StatusBadge(label: status.toUpperCase(), type: StatusType.paid);
    } else if (lower.contains('pending') || lower.contains('awaiting')) {
      return StatusBadge(label: status.toUpperCase(), type: StatusType.pending);
    } else if (lower.contains('cheque')) {
      return StatusBadge(label: status.toUpperCase(), type: StatusType.cheque);
    } else if (lower.contains('bank') || lower.contains('wire')) {
      return StatusBadge(label: status.toUpperCase(), type: StatusType.bankTransfer);
    } else if (lower.contains('cash')) {
      return StatusBadge(label: status.toUpperCase(), type: StatusType.cash);
    } else if (lower.contains('transit') || lower.contains('shipping')) {
      return StatusBadge(label: status.toUpperCase(), type: StatusType.inTransit);
    } else if (lower.contains('overdue')) {
      return StatusBadge(label: status.toUpperCase(), type: StatusType.overdue);
    }
    return StatusBadge(label: status.toUpperCase(), type: StatusType.neutral);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final (Color textColor, Color bgColor) = _resolveColors(isDark);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppDimensions.borderRadiusSm,
        border: Border.all(
          color: textColor.withValues(alpha: isDark ? 0.3 : 0.2),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppStyles.labelSmall.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }

  (Color, Color) _resolveColors(bool isDark) {
    switch (type) {
      case StatusType.paid:
        return (
          AppColors.success,
          isDark ? AppColors.successBgDark : AppColors.successBgLight,
        );
      case StatusType.pending:
        return (
          AppColors.warning,
          isDark ? AppColors.warningBgDark : AppColors.warningBgLight,
        );
      case StatusType.cheque:
        return (
          AppColors.chequeAccent,
          isDark
              ? AppColors.chequeAccent.withValues(alpha: 0.2)
              : AppColors.chequeAccent.withValues(alpha: 0.1),
        );
      case StatusType.bankTransfer:
        return (
          AppColors.bankTransferAccent,
          isDark
              ? AppColors.bankTransferAccent.withValues(alpha: 0.2)
              : AppColors.bankTransferAccent.withValues(alpha: 0.1),
        );
      case StatusType.cash:
        return (
          AppColors.cashAccent,
          isDark
              ? AppColors.cashAccent.withValues(alpha: 0.2)
              : AppColors.cashAccent.withValues(alpha: 0.1),
        );
      case StatusType.inTransit:
        return (
          AppColors.info,
          isDark ? AppColors.infoBgDark : AppColors.infoBgLight,
        );
      case StatusType.customsCleared:
        return (
          AppColors.primary,
          isDark ? AppColors.primaryContainerDark : AppColors.primaryContainer,
        );
      case StatusType.overdue:
        return (
          AppColors.error,
          isDark ? AppColors.errorBgDark : AppColors.errorBgLight,
        );
      case StatusType.neutral:
        return (
          isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.04),
        );
    }
  }
}
