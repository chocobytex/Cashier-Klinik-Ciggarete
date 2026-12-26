import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../login/login_controller.dart';
import 'pos_controller.dart';
import 'widgets/pos_cart_panel.dart';
import 'widgets/pos_product_grid_card.dart';
import 'widgets/pos_product_list_tile.dart';

const List<String> _monthNames = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

class PosPage extends ConsumerStatefulWidget {
  const PosPage({super.key});

  @override
  ConsumerState<PosPage> createState() => _PosPageState();
}

class _PosPageState extends ConsumerState<PosPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showComingSoon(String feature) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.surfaceSelectedSecondary,
          content: Text(
            '$feature akan disambungkan pada tahap berikutnya.',
            style: AppTypography.body14.copyWith(color: AppColors.inkInverse),
          ),
        ),
      );
  }

  String _formatClock(DateTime now) {
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _formatDate(DateTime now) {
    return '${now.day} ${_monthNames[now.month - 1]}';
  }

  Widget _buildRoundAction({
    required IconData icon,
    required VoidCallback onTap,
    bool showDot = false,
  }) {
    return Material(
      color: AppColors.surfaceControl,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.borderDefault, width: 1),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 48,
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 20, color: AppColors.inkPrimary),
              if (showDot)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.actionPrimary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildClock(DateTime now) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_formatClock(now), style: AppTypography.heading20),
        Text(_formatDate(now), style: AppTypography.helper12),
      ],
    );
  }

  Widget _buildSearchBar(PosState state) {
    final hasQuery = state.searchQuery.trim().isNotEmpty;
    final notFound = hasQuery && state.filteredProducts.isEmpty;

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: notFound ? AppColors.surfacePending : AppColors.surfaceSubtle,
        border: Border.all(
          color: notFound ? AppColors.borderFocus : AppColors.borderDefault,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        spacing: 10,
        children: [
          Icon(
            LucideIcons.search,
            size: 18,
            color: notFound ? AppColors.inkAccent : AppColors.inkSecondary,
          ),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: AppTypography.body14,
              cursorColor: AppColors.actionPrimary,
              decoration: InputDecoration.collapsed(
                hintText: 'Cari Barang...',
                hintStyle: AppTypography.body14.copyWith(
                  color: AppColors.inkDisabled,
                ),
              ),
              onChanged:
                  ref.read(posControllerProvider.notifier).setSearchQuery,
            ),
          ),
          if (notFound)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceCanvas,
                border: Border.all(
                  color: AppColors.borderFocus,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '0 hasil',
                style: AppTypography.meta11.copyWith(
                  color: AppColors.inkAccent,
                ),
              ),
            ),
          if (hasQuery)
            Material(
              color: AppColors.surfaceControl,
              borderRadius: BorderRadius.circular(6),
              child: InkWell(
                onTap: () {
                  _searchController.clear();
                  ref.read(posControllerProvider.notifier).setSearchQuery('');
                },
                borderRadius: BorderRadius.circular(6),
                child: const SizedBox(
                  width: 26,
                  height: 26,
                  child: Icon(
                    LucideIcons.x,
                    size: 14,
                    color: AppColors.inkPrimary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTopActions(LoginState loginState) {
    final avatarInitial = loginState.email.isNotEmpty
        ? loginState.email[0].toUpperCase()
        : 'A';

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      spacing: 14,
      children: [
        _buildRoundAction(
          icon: LucideIcons.bell,
          showDot: true,
          onTap: () => _showComingSoon('Notifikasi'),
        ),
        _buildRoundAction(
          icon: LucideIcons.history,
          onTap: () => _showComingSoon('Riwayat pesanan'),
        ),
        _buildRoundAction(
          icon: LucideIcons.settings,
          onTap: () => _showComingSoon('Pengaturan kasir'),
        ),
        Material(
          color: AppColors.surfaceSelectedSecondary,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: () => _showComingSoon('Profil & shift'),
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 48,
              height: 48,
              child: Center(
                child: Text(
                  avatarInitial,
                  style: AppTypography.sectionTitle16.copyWith(
                    color: AppColors.inkInverse,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildViewModeButton({
    required PosViewMode mode,
    required IconData icon,
    required PosState state,
  }) {
    final active = state.viewMode == mode;
    return Material(
      color: active ? AppColors.surfaceCanvas : Colors.transparent,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: () => ref.read(posControllerProvider.notifier).setViewMode(mode),
        borderRadius: BorderRadius.circular(6),
        child: SizedBox(
          width: 33,
          height: 32,
          child: Icon(
            icon,
            size: 17,
            color: active ? AppColors.inkPrimary : AppColors.inkSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildCatalogPanel(PosState state) {
    final controller = ref.read(posControllerProvider.notifier);
    final filtered = state.filteredProducts;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceCanvas,
        border: Border.all(color: AppColors.borderPanel, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 8,
                    children: [
                      for (final category in state.categories)
                        Material(
                          color: state.selectedCategory == category
                              ? AppColors.surfaceSelectedSecondary
                              : AppColors.surfaceControl,
                          borderRadius: BorderRadius.circular(8),
                          child: InkWell(
                            onTap: () => controller.selectCategory(category),
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              height: 38,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              alignment: Alignment.center,
                              child: Text(
                                category,
                                style: AppTypography.label13.copyWith(
                                  color: state.selectedCategory == category
                                      ? AppColors.inkInverse
                                      : AppColors.inkPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 74,
                height: 38,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceControl,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  spacing: 2,
                  children: [
                    _buildViewModeButton(
                      mode: PosViewMode.list,
                      icon: LucideIcons.list,
                      state: state,
                    ),
                    _buildViewModeButton(
                      mode: PosViewMode.grid,
                      icon: LucideIcons.layoutGrid,
                      state: state,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Material(
                color: AppColors.surfaceControl,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: controller.cycleSortMode,
                  borderRadius: BorderRadius.circular(8),
                  child: const SizedBox(
                    width: 38,
                    height: 38,
                    child: Icon(
                      LucideIcons.listFilter,
                      size: 18,
                      color: AppColors.inkPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      'Barang tidak ditemukan',
                      style: AppTypography.body14.copyWith(
                        color: AppColors.inkSecondary,
                      ),
                    ),
                  )
                : state.viewMode == PosViewMode.list
                    ? ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final product = filtered[index];
                          return PosProductListTile(
                            product: product,
                            cartQty: state.cart[product.id] ?? 0,
                            onAdd: () => controller.addToCart(product.id),
                          );
                        },
                      )
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 200,
                          mainAxisExtent: 142,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final product = filtered[index];
                          return PosProductGridCard(
                            product: product,
                            cartQty: state.cart[product.id] ?? 0,
                            onAdd: () => controller.addToCart(product.id),
                          );
                        },
                      ),
          ),
          const SizedBox(height: 10),
          Text(
            'Menampilkan ${filtered.length} dari ${state.products.length} barang · Scan barcode atau ketik untuk mencari',
            style: AppTypography.helper12,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(posControllerProvider);
    final controller = ref.read(posControllerProvider.notifier);
    final loginState = ref.watch(loginControllerProvider);
    final now = DateTime.now();

    final cartPanel = PosCartPanel(
      state: state,
      onIncrement: controller.addToCart,
      onDecrement: controller.decrementFromCart,
      onClearCart: controller.clearCart,
      onSelectPaymentMethod: controller.selectPaymentMethod,
      onCheckout: () => _showComingSoon('Pembayaran'),
      onHold: () => _showComingSoon('Simpan pesanan'),
      onSelectCustomer: () => _showComingSoon('Pilih pelanggan'),
      onSelectDiscount: () => _showComingSoon('Diskon / promo'),
    );

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 20, 32, 24),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 960) {
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              _buildClock(now),
                              const SizedBox(width: 24),
                              Expanded(child: _buildSearchBar(state)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 24),
                        SizedBox(
                          width: 345,
                          child: _buildTopActions(loginState),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: _buildCatalogPanel(state)),
                          const SizedBox(width: 24),
                          SizedBox(width: 345, child: cartPanel),
                        ],
                      ),
                    ),
                  ],
                );
              }
              return Column(
                children: [
                  Row(
                    children: [
                      _buildClock(now),
                      Expanded(child: _buildTopActions(loginState)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildSearchBar(state),
                  const SizedBox(height: 12),
                  Expanded(flex: 3, child: _buildCatalogPanel(state)),
                  const SizedBox(height: 16),
                  Expanded(flex: 2, child: cartPanel),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
