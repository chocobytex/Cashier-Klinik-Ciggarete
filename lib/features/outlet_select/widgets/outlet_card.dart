import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class OutletCard extends StatelessWidget {
  const OutletCard({
    super.key,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 13),
          decoration: BoxDecoration(
            color: selected ? AppColors.surfaceSelected : AppColors.surfaceCanvas,
            border: Border.all(
              color: selected ? AppColors.borderFocus : AppColors.borderDefault,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            children: [
              const Icon(
                LucideIcons.store,
                size: 18,
                color: AppColors.inkSecondary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  name,
                  style: AppTypography.bodyBold14,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (selected) ...[
                const SizedBox(width: 8),
                const Icon(
                  LucideIcons.check,
                  size: 18,
                  color: AppColors.inkAccent,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
