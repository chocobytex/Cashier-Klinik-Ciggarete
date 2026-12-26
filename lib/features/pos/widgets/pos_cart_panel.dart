import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/app_button.dart';
import '../pos_controller.dart';

class PosCartPanel extends StatelessWidget {
  const PosCartPanel({
    super.key,
    required this.state,
    required this.onIncrement,
    required this.onDecrement,
    required this.onClearCart,
    required this.onSelectPaymentMethod,
    required this.onCheckout,
    this.onHold,
    this.onSelectCustomer,
    this.onSelectDiscount,
  });

  final PosState state;
  final ValueChanged<String> onIncrement;
  final ValueChanged<String> onDecrement;
  final VoidCallback onClearCart;
  final ValueChanged<PosPaymentMethod> onSelectPaymentMethod;
  final VoidCallback onCheckout;
  final VoidCallback? onHold;
  final VoidCallback? onSelectCustomer;
  final VoidCallback? onSelectDiscount;

  Widget _buildHeaderIcon({
    required IconData icon,
    required VoidCallback? onTap,
  }) {
    final enabled = onTap != null;
    return Material(
      color: AppColors.surfaceControl,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(
            icon,
            size: 16,
            color: enabled ? AppColors.inkPrimary : AppColors.inkDisabled,
          ),
        ),
      ),
    );
  }

  Widget _buildActionRow({
    required IconData icon,
    required String label,
    required String hint,
    required bool filled,
    required VoidCallback? onTap,
  }) {
    return Material(
      color: filled ? AppColors.surfaceControl : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: filled
                ? null
                : Border.all(color: AppColors.borderDefault, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(icon, size: 16, color: AppColors.inkPrimary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.helper12.copyWith(
                    color: AppColors.inkPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                hint,
                style: AppTypography.meta11,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentToggle(PosPaymentMethod method, String label) {
    final active = state.paymentMethod == method;
    return Expanded(
      child: Material(
        color: active
            ? AppColors.surfaceSelectedSecondary
            : AppColors.surfaceControl,
        borderRadius: BorderRadius.circular(7),
        child: InkWell(
          onTap: () => onSelectPaymentMethod(method),
          borderRadius: BorderRadius.circular(7),
          child: SizedBox(
            height: 40,
            child: Center(
              child: Text(
                label,
                style: AppTypography.label13.copyWith(
                  color: active ? AppColors.inkInverse : AppColors.inkPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCartItemRow(PosCartItem item) {
    final canIncrement = item.qty < item.product.stock;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                item.product.name,
                style: AppTypography.bodyBold14,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              formatRupiah(item.subtotal),
              style: AppTypography.bodyBold14,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              formatRupiah(item.product.price),
              style: AppTypography.helper12,
            ),
            Container(
              width: 92,
              height: 30,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: AppColors.surfaceControl,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Material(
                    color: AppColors.surfaceCanvas,
                    borderRadius: BorderRadius.circular(6),
                    child: InkWell(
                      onTap: () => onDecrement(item.product.id),
                      borderRadius: BorderRadius.circular(6),
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: Icon(
                          LucideIcons.minus,
                          size: 14,
                          color: AppColors.inkPrimary,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        '${item.qty}',
                        style: AppTypography.label13,
                      ),
                    ),
                  ),
                  Material(
                    color: AppColors.surfaceCanvas,
                    borderRadius: BorderRadius.circular(6),
                    child: InkWell(
                      onTap:
                          canIncrement ? () => onIncrement(item.product.id) : null,
                      borderRadius: BorderRadius.circular(6),
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: Icon(
                          LucideIcons.plus,
                          size: 14,
                          color: canIncrement
                              ? AppColors.inkPrimary
                              : AppColors.inkDisabled,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = state.cartItems;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        border: Border.all(color: AppColors.borderPanel, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Pesanan (${state.totalItems})',
                    style: AppTypography.heading20,
                  ),
                ),
                _buildHeaderIcon(
                  icon: LucideIcons.save,
                  onTap: items.isEmpty ? null : onHold,
                ),
                const SizedBox(width: 8),
                _buildHeaderIcon(
                  icon: LucideIcons.trash2,
                  onTap: items.isEmpty ? null : onClearCart,
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      'Belum ada barang dipilih',
                      style: AppTypography.helper12,
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(),
                    ),
                    itemBuilder: (context, index) =>
                        _buildCartItemRow(items[index]),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildActionRow(
                  icon: LucideIcons.userRound,
                  label: '+ Tambah pelanggan',
                  hint: 'Poin / grosir',
                  filled: true,
                  onTap: onSelectCustomer,
                ),
                const SizedBox(height: 8),
                _buildActionRow(
                  icon: LucideIcons.tag,
                  label: '+ Diskon / promo',
                  hint: 'Opsional',
                  filled: false,
                  onTap: onSelectDiscount,
                ),
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 10),
                Row(
                  spacing: 8,
                  children: [
                    _buildPaymentToggle(PosPaymentMethod.qris, 'QRIS'),
                    _buildPaymentToggle(PosPaymentMethod.cash, 'Tunai'),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total bayar',
                      style: AppTypography.bodyBold14,
                      maxLines: 1,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Text(
                          formatRupiah(state.totalPrice),
                          style: AppTypography.amount21,
                          maxLines: 1,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                AppButton(
                  label: 'Bayar',
                  variant: AppButtonVariant.primary,
                  expand: true,
                  onPressed: items.isEmpty ? null : onCheckout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
