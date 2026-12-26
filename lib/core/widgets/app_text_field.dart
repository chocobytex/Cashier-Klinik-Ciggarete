import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.helperText,
    this.errorText,
    this.errorBadgeText,
    this.obscureText = false,
    this.enabled = true,
    this.keyboardType,
    this.textInputAction,
    this.suffixIcon,
    this.onSuffixTap,
    this.onChanged,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final String? errorBadgeText;
  final bool obscureText;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()..addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (_isFocused != _focusNode.hasFocus) {
      setState(() => _isFocused = _focusNode.hasFocus);
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.enabled;
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    final message = widget.errorText ?? widget.helperText;

    final Color backgroundColor;
    final Border border;
    if (!enabled) {
      backgroundColor = AppColors.surfaceControl;
      border = Border.all(color: AppColors.borderDivider, width: 1);
    } else if (hasError) {
      backgroundColor = AppColors.surfacePending;
      border = Border.all(color: AppColors.borderFocus, width: 1.5);
    } else if (_isFocused) {
      backgroundColor = AppColors.surfaceSelected;
      border = Border.all(color: AppColors.borderFocus, width: 1.5);
    } else {
      backgroundColor = AppColors.surfaceCanvas;
      border = Border.all(color: AppColors.borderDefault, width: 1);
    }

    final Color messageColor;
    if (!enabled) {
      messageColor = AppColors.inkDisabled;
    } else if (hasError) {
      messageColor = AppColors.inkAccent;
    } else {
      messageColor = AppColors.inkSecondary;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: AppTypography.label13.copyWith(
            color: enabled ? AppColors.inkPrimary : AppColors.inkDisabled,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 13),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: border,
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: Alignment.center,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  enabled: enabled,
                  obscureText: widget.obscureText,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  cursorColor: AppColors.actionPrimary,
                  style: AppTypography.body14.copyWith(
                    color:
                        enabled ? AppColors.inkPrimary : AppColors.inkDisabled,
                  ),
                  decoration: InputDecoration.collapsed(
                    hintText: widget.hintText,
                    hintStyle: AppTypography.body14.copyWith(
                      color: AppColors.inkDisabled,
                    ),
                  ),
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                ),
              ),
              if (hasError && widget.errorBadgeText != null) ...[
                const SizedBox(width: 8),
                Text(
                  widget.errorBadgeText!,
                  style: AppTypography.helper12.copyWith(
                    color: AppColors.inkAccent,
                  ),
                ),
              ],
              if (widget.suffixIcon != null) ...[
                const SizedBox(width: 8),
                IconButton(
                  onPressed: enabled ? widget.onSuffixTap : null,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  style: const ButtonStyle(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(
                    widget.suffixIcon,
                    size: 18,
                    color: enabled
                        ? AppColors.inkSecondary
                        : AppColors.inkDisabled,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (message != null && message.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            message,
            style: AppTypography.helper12.copyWith(color: messageColor),
          ),
        ],
      ],
    );
  }
}
