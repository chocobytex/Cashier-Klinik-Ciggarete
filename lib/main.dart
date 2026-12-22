import 'package:flutter/material.dart';
import 'store.dart';
import 'screens.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = Store();
  await store.load();
  runApp(MaterialApp(
    title: 'Cashier Klinik Ciggarate',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF1F5C4A)),
    home: Home(store: store),
  ));
}

class Home extends StatefulWidget {
  const Home({super.key, required this.store});
  final Store store;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: const Text('Cashier Klinik Ciggarate')),
        body: [
          KasirPage(store: widget.store),
          ProdukPage(store: widget.store),
          RiwayatPage(store: widget.store),
        ][tab],
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.point_of_sale), label: 'Kasir'),
            NavigationDestination(icon: Icon(Icons.inventory_2), label: 'Produk'),
            NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Riwayat'),
          ],
        ),
      ),
    );
  }
}
