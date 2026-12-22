import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

String rupiah(int n) {
  final s = n.abs().toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.');
  return '${n < 0 ? '-' : ''}Rp$s';
}

class Product {
  Product(this.id, this.name, this.price, this.stock);
  final String id;
  String name;
  int price, stock;
  Map<String, dynamic> toJson() =>
      {'id': id, 'name': name, 'price': price, 'stock': stock};
  factory Product.fromJson(Map<String, dynamic> j) =>
      Product(j['id'], j['name'], j['price'], j['stock']);
}

class Store extends ChangeNotifier {
  List<Product> products = [
    Product('1', 'Contoh Produk A', 25000, 20),
    Product('2', 'Contoh Produk B', 30000, 15),
    Product('3', 'Korek Api', 3000, 50),
  ];
  List<Map<String, dynamic>> sales = [];
  final Map<String, int> cart = {};

  Product find(String id) => products.firstWhere((p) => p.id == id);

  int get total =>
      cart.entries.fold(0, (sum, e) => sum + find(e.key).price * e.value);

  void add(Product p) {
    final qty = cart[p.id] ?? 0;
    if (qty >= p.stock) return;
    cart[p.id] = qty + 1;
    notifyListeners();
  }

  void reduce(String id) {
    final qty = cart[id] ?? 0;
    if (qty <= 1) {
      cart.remove(id);
    } else {
      cart[id] = qty - 1;
    }
    notifyListeners();
  }

  Future<void> pay(int cash) async {
    if (cart.isEmpty || cash < total) return;
    sales.insert(0, {
      'time': DateTime.now().toIso8601String(),
      'total': total,
      'cash': cash,
      'items': cart.entries
          .map((e) => '${find(e.key).name} x${e.value}')
          .toList(),
    });
    cart.forEach((id, qty) => find(id).stock -= qty);
    cart.clear();
    await save();
  }

  Future<void> saveProduct(Product p) async {
    final i = products.indexWhere((x) => x.id == p.id);
    if (i < 0) {
      products.add(p);
    } else {
      products[i] = p;
    }
    cart.remove(p.id);
    await save();
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final p = prefs.getString('products');
    final s = prefs.getString('sales');
    if (p != null) {
      products = (jsonDecode(p) as List).map((e) => Product.fromJson(e)).toList();
    }
    if (s != null) {
      sales = List<Map<String, dynamic>>.from(jsonDecode(s));
    }
  }

  Future<void> save() async {
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('products', jsonEncode(products));
    await prefs.setString('sales', jsonEncode(sales));
  }
}
