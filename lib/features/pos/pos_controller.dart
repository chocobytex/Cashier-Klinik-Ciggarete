import 'package:flutter_riverpod/flutter_riverpod.dart';

enum PosViewMode { list, grid }

enum PosPaymentMethod { qris, cash }

enum PosSortMode { defaultOrder, nameAsc, priceAsc, stockDesc }

class PosProductModel {
  const PosProductModel({
    required this.id,
    required this.initials,
    required this.name,
    required this.category,
    required this.sku,
    required this.price,
    required this.stock,
  });

  final String id;
  final String initials;
  final String name;
  final String category;
  final String sku;
  final int price;
  final int stock;

  bool get isOutOfStock => stock <= 0;
  bool get isLowStock => stock > 0 && stock <= 5;
}

class PosCartItem {
  const PosCartItem({
    required this.product,
    required this.qty,
  });

  final PosProductModel product;
  final int qty;

  int get subtotal => product.price * qty;
}

const List<String> _categories = [
  'Semua',
  'Filter',
  'Click',
  'Kretek',
  'Putih',
];

const List<PosProductModel> _initialProducts = [
  PosProductModel(
    id: '1',
    initials: 'SA',
    name: 'Sampoerna A Mild 16',
    category: 'Filter',
    sku: 'SAM-16',
    price: 31000,
    stock: 24,
  ),
  PosProductModel(
    id: '2',
    initials: 'MM',
    name: 'Marlboro Merah',
    category: 'Filter',
    sku: 'MLB-MR',
    price: 36000,
    stock: 3,
  ),
  PosProductModel(
    id: '3',
    initials: 'GG',
    name: 'Gudang Garam Surya 16',
    category: 'Kretek',
    sku: 'GGS-16',
    price: 35000,
    stock: 40,
  ),
  PosProductModel(
    id: '4',
    initials: 'LA',
    name: 'LA Lights 16',
    category: 'Putih',
    sku: 'LAL-16',
    price: 32000,
    stock: 18,
  ),
  PosProductModel(
    id: '5',
    initials: 'SM',
    name: 'Surya Pro Mild 16',
    category: 'Click',
    sku: 'SPM-16',
    price: 33000,
    stock: 4,
  ),
  PosProductModel(
    id: '6',
    initials: 'DN',
    name: 'Dunhill Mild 20',
    category: 'Filter',
    sku: 'DHL-20',
    price: 38000,
    stock: 12,
  ),
  PosProductModel(
    id: '7',
    initials: 'DS',
    name: 'Djarum Super 12',
    category: 'Kretek',
    sku: 'DJS-12',
    price: 24000,
    stock: 0,
  ),
];

class PosState {
  const PosState({
    this.products = _initialProducts,
    this.categories = _categories,
    this.cart = const {},
    this.searchQuery = '',
    this.selectedCategory = 'Semua',
    this.viewMode = PosViewMode.list,
    this.sortMode = PosSortMode.defaultOrder,
    this.paymentMethod = PosPaymentMethod.cash,
  });

  final List<PosProductModel> products;
  final List<String> categories;
  final Map<String, int> cart;
  final String searchQuery;
  final String selectedCategory;
  final PosViewMode viewMode;
  final PosSortMode sortMode;
  final PosPaymentMethod paymentMethod;

  List<PosProductModel> get filteredProducts {
    final normalizedQuery = searchQuery.trim().toLowerCase();
    final result = products.where((product) {
      final matchesCategory =
          selectedCategory == 'Semua' || product.category == selectedCategory;
      final matchesQuery = normalizedQuery.isEmpty ||
          product.name.toLowerCase().contains(normalizedQuery) ||
          product.sku.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();

    switch (sortMode) {
      case PosSortMode.defaultOrder:
        break;
      case PosSortMode.nameAsc:
        result.sort((a, b) => a.name.compareTo(b.name));
      case PosSortMode.priceAsc:
        result.sort((a, b) => a.price.compareTo(b.price));
      case PosSortMode.stockDesc:
        result.sort((a, b) => b.stock.compareTo(a.stock));
    }

    return result;
  }

  List<PosCartItem> get cartItems {
    final items = <PosCartItem>[];
    for (final entry in cart.entries) {
      final product = products.firstWhere((p) => p.id == entry.key);
      items.add(PosCartItem(product: product, qty: entry.value));
    }
    return items;
  }

  int get totalItems => cart.values.fold(0, (sum, qty) => sum + qty);

  int get totalPrice => cartItems.fold(0, (sum, item) => sum + item.subtotal);

  PosState copyWith({
    List<PosProductModel>? products,
    List<String>? categories,
    Map<String, int>? cart,
    String? searchQuery,
    String? selectedCategory,
    PosViewMode? viewMode,
    PosSortMode? sortMode,
    PosPaymentMethod? paymentMethod,
  }) {
    return PosState(
      products: products ?? this.products,
      categories: categories ?? this.categories,
      cart: cart ?? this.cart,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      viewMode: viewMode ?? this.viewMode,
      sortMode: sortMode ?? this.sortMode,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}

final posControllerProvider =
    NotifierProvider<PosController, PosState>(PosController.new);

class PosController extends Notifier<PosState> {
  @override
  PosState build() => const PosState();

  void setSearchQuery(String value) {
    state = state.copyWith(searchQuery: value);
  }

  void selectCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  void setViewMode(PosViewMode mode) {
    state = state.copyWith(viewMode: mode);
  }

  void cycleSortMode() {
    const modes = PosSortMode.values;
    final nextIndex = (modes.indexOf(state.sortMode) + 1) % modes.length;
    state = state.copyWith(sortMode: modes[nextIndex]);
  }

  void selectPaymentMethod(PosPaymentMethod method) {
    state = state.copyWith(paymentMethod: method);
  }

  void addToCart(String productId) {
    final product = state.products.firstWhere((p) => p.id == productId);
    final currentQty = state.cart[productId] ?? 0;
    if (product.isOutOfStock || currentQty >= product.stock) return;

    final updated = Map<String, int>.from(state.cart);
    updated[productId] = currentQty + 1;
    state = state.copyWith(cart: updated);
  }

  void decrementFromCart(String productId) {
    final currentQty = state.cart[productId] ?? 0;
    if (currentQty <= 0) return;

    final updated = Map<String, int>.from(state.cart);
    if (currentQty <= 1) {
      updated.remove(productId);
    } else {
      updated[productId] = currentQty - 1;
    }
    state = state.copyWith(cart: updated);
  }

  void clearCart() {
    state = state.copyWith(cart: const {});
  }
}
