import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final double height;
  final double? width;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.height = 52.0,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final resolvedBg = isOutlined
        ? Colors.transparent
        : (backgroundColor ?? AppColors.primary);

    final resolvedFg = isOutlined
        ? (textColor ?? (isDark ? AppColors.textPrimaryDark : AppColors.primaryDark))
        : (textColor ?? Colors.white);

    final borderSide = isOutlined
        ? BorderSide(
            color: backgroundColor ?? (isDark ? AppColors.darkBorder : AppColors.lightBorder),
            width: 1.5,
          )
        : BorderSide.none;

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: Material(
        color: resolvedBg,
        shape: RoundedRectangleBorder(
          borderRadius: AppDimensions.borderRadiusMd,
          side: borderSide,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          splashColor: resolvedFg.withValues(alpha: 0.12),
          highlightColor: resolvedFg.withValues(alpha: 0.06),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      valueColor: AlwaysStoppedAnimation<Color>(resolvedFg),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: AppDimensions.iconMd, color: resolvedFg),
                        const SizedBox(width: AppDimensions.sm),
                      ],
                      Text(
                        text,
                        style: AppStyles.labelLarge.copyWith(
                          color: resolvedFg,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
