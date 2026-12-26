import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../pos_controller.dart';

class PosProductListTile extends StatelessWidget {
  const PosProductListTile({
    super.key,
    required this.product,
    required this.cartQty,
    required this.onAdd,
  });

  final PosProductModel product;
  final int cartQty;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final inCart = cartQty > 0;
    final canAdd = !product.isOutOfStock && cartQty < product.stock;

    final backgroundColor = inCart
        ? Color.alphaBlend(AppColors.surfaceSelected, AppColors.surfaceCanvas)
        : AppColors.surfaceCanvas;
    final borderColor = inCart ? AppColors.borderFocus : AppColors.borderPanel;

    final stockText = product.isOutOfStock ? 'Habis' : '${product.stock} bks';
    final stockColor = product.isOutOfStock
        ? AppColors.inkDisabled
        : product.isLowStock
            ? AppColors.inkAccent
            : AppColors.inkSecondary;

    final tile = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: canAdd ? onAdd : null,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          height: 66,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: borderColor, width: 1),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            spacing: 12,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.surfaceControl,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  product.initials,
                  style: AppTypography.helper12.copyWith(
                    color: product.isOutOfStock
                        ? AppColors.inkDisabled
                        : AppColors.inkPrimary,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: AppTypography.bodyBold14.copyWith(
                        color: product.isOutOfStock
                            ? AppColors.inkDisabled
                            : AppColors.inkPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${product.category} · ${product.sku}',
                      style: AppTypography.helper12.copyWith(
                        color: product.isOutOfStock
                            ? AppColors.inkDisabled
                            : AppColors.inkSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatRupiah(product.price),
                    style: AppTypography.bodyBold14.copyWith(
                      color: product.isOutOfStock
                          ? AppColors.inkDisabled
                          : AppColors.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stockText,
                    style: AppTypography.helper12.copyWith(color: stockColor),
                  ),
                ],
              ),
              if (inCart)
                Container(
                  width: 27,
                  height: 25,
                  decoration: BoxDecoration(
                    color: AppColors.actionPrimary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$cartQty',
                    style: AppTypography.button14,
                  ),
                ),
              SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceControl,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      product.isOutOfStock
                          ? LucideIcons.minus
                          : LucideIcons.plus,
                      size: 18,
                      color:
                          canAdd ? AppColors.inkPrimary : AppColors.inkDisabled,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (product.isOutOfStock) {
      return Opacity(opacity: 0.45, child: tile);
    }
    return tile;
  }
}
