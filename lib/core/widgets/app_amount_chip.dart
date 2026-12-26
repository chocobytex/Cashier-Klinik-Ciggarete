import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class AppAmountChip extends StatelessWidget {
  const AppAmountChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final disabled = onTap == null;
    final Color backgroundColor;
    final Border? border;
    final Color textColor;

    if (disabled) {
      backgroundColor = AppColors.surfaceSubtle;
      border = null;
      textColor = AppColors.inkDisabled;
    } else if (selected) {
      backgroundColor = AppColors.surfaceSelected;
      border = Border.all(color: AppColors.borderFocus, width: 1);
      textColor = AppColors.inkPrimary;
    } else {
      backgroundColor = AppColors.surfaceControl;
      border = null;
      textColor = AppColors.inkPrimary;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: border,
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTypography.button14.copyWith(color: textColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
