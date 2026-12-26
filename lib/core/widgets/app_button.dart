import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

enum AppButtonVariant { primary, secondary, outline, destructive }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool expand;

  bool get _isDisabled => isLoading || onPressed == null;

  Color _resolveBackground(Set<WidgetState> states) {
    final disabled = states.contains(WidgetState.disabled);
    final pressed = states.contains(WidgetState.pressed);
    final hovered = states.contains(WidgetState.hovered);

    switch (variant) {
      case AppButtonVariant.primary:
        if (disabled) return AppColors.surfaceControl;
        if (pressed) return AppColors.surfaceSelectedSecondary;
        if (hovered) return AppColors.actionPrimaryHover;
        return AppColors.actionPrimary;
      case AppButtonVariant.secondary:
        if (disabled) return AppColors.surfaceSubtle;
        if (pressed) return AppColors.surfaceSelectedSecondary;
        return AppColors.surfaceControl;
      case AppButtonVariant.outline:
        if (disabled) return AppColors.surfaceCanvas;
        if (pressed) return AppColors.surfaceControl;
        if (hovered) return AppColors.surfaceSubtle;
        return AppColors.surfaceCanvas;
      case AppButtonVariant.destructive:
        if (disabled) return AppColors.surfaceSubtle;
        if (pressed) return AppColors.surfaceSelectedSecondary;
        return AppColors.surfacePending;
    }
  }

  Color _resolveForeground(Set<WidgetState> states) {
    final disabled = states.contains(WidgetState.disabled);
    final pressed = states.contains(WidgetState.pressed);

    if (disabled) return AppColors.inkDisabled;

    switch (variant) {
      case AppButtonVariant.primary:
        return AppColors.inkInverse;
      case AppButtonVariant.secondary:
        return pressed ? AppColors.inkInverse : AppColors.inkPrimary;
      case AppButtonVariant.outline:
        return AppColors.inkPrimary;
      case AppButtonVariant.destructive:
        return pressed ? AppColors.inkInverse : AppColors.inkAccent;
    }
  }

  BorderSide _resolveSide(Set<WidgetState> states) {
    final disabled = states.contains(WidgetState.disabled);
    final pressed = states.contains(WidgetState.pressed);
    final hovered = states.contains(WidgetState.hovered);

    switch (variant) {
      case AppButtonVariant.primary:
        if (!disabled && !pressed && hovered) {
          return const BorderSide(color: AppColors.borderFocus, width: 1.5);
        }
        return BorderSide.none;
      case AppButtonVariant.secondary:
        if (!disabled && !pressed && hovered) {
          return const BorderSide(color: AppColors.borderDefault, width: 1);
        }
        return BorderSide.none;
      case AppButtonVariant.outline:
        if (disabled) {
          return const BorderSide(color: AppColors.borderDivider, width: 1);
        }
        if (pressed) {
          return const BorderSide(color: AppColors.borderFocus, width: 1);
        }
        return const BorderSide(color: AppColors.borderDefault, width: 1);
      case AppButtonVariant.destructive:
        if (disabled) {
          return const BorderSide(color: AppColors.borderDivider, width: 1);
        }
        if (pressed) {
          return BorderSide.none;
        }
        return BorderSide(
          color: AppColors.borderFocus,
          width: hovered ? 1.5 : 1,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final fgColor = _resolveForeground(
      _isDisabled ? const {WidgetState.disabled} : const {},
    );

    final button = TextButton(
      onPressed: _isDisabled ? null : onPressed,
      style: ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        fixedSize: const WidgetStatePropertyAll(Size.fromHeight(44)),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 16),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        ),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        backgroundColor: WidgetStateProperty.resolveWith(_resolveBackground),
        foregroundColor: WidgetStateProperty.resolveWith(_resolveForeground),
        side: WidgetStateProperty.resolveWith(_resolveSide),
        textStyle: WidgetStatePropertyAll(AppTypography.button14),
      ),
      child: isLoading
          ? SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: fgColor,
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Text(label),
                if (icon != null) Icon(icon, size: 16),
              ],
            ),
    );

    if (expand) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}
