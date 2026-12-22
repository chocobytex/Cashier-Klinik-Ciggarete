import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'store.dart';

class KasirPage extends StatefulWidget {
  const KasirPage({super.key, required this.store});
  final Store store;
  @override
  State<KasirPage> createState() => _KasirPageState();
}

class _KasirPageState extends State<KasirPage> {
  String query = '';

  Future<void> checkout() async {
    final store = widget.store;
    var input = '';
    final cash = await showDialog<int>(
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setDialog) {
        final paid = int.tryParse(input) ?? 0;
        return AlertDialog(
          title: Text('Total ${rupiah(store.total)}'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(labelText: 'Uang diterima'),
              onChanged: (v) => setDialog(() => input = v),
            ),
            const SizedBox(height: 12),
            Text(paid >= store.total
                ? 'Kembalian ${rupiah(paid - store.total)}'
                : 'Kurang ${rupiah(store.total - paid)}'),
          ]),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal')),
            FilledButton(
                onPressed: paid >= store.total
                    ? () => Navigator.pop(context, paid)
                    : null,
                child: const Text('Bayar')),
          ],
        );
      }),
    );
    if (cash == null) return;
    final change = cash - store.total;
    await store.pay(cash);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Pembayaran tersimpan. Kembalian ${rupiah(change)}')));
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    final list = store.products
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return Column(children: [
      Padding(
        padding: const EdgeInsets.all(12),
        child: TextFormField(
          initialValue: query,
          decoration: const InputDecoration(
              hintText: 'Cari produk',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder()),
          onChanged: (v) => setState(() => query = v),
        ),
      ),
      Expanded(
        child: ListView(children: [
          for (final p in list)
            ListTile(
              title: Text(p.name),
              subtitle: Text('${rupiah(p.price)}, stok ${p.stock}'),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(
                    onPressed: store.cart.containsKey(p.id)
                        ? () => store.reduce(p.id)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline)),
                Text('${store.cart[p.id] ?? 0}'),
                IconButton(
                    onPressed: (store.cart[p.id] ?? 0) < p.stock
                        ? () => store.add(p)
                        : null,
                    icon: const Icon(Icons.add_circle)),
              ]),
            ),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.all(12),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            onPressed: store.cart.isEmpty ? null : checkout,
            child: Text('Bayar ${rupiah(store.total)}'),
          ),
        ),
      ),
    ]);
  }
}

class ProdukPage extends StatelessWidget {
  const ProdukPage({super.key, required this.store});
  final Store store;

  Future<void> edit(BuildContext context, [Product? p]) async {
    var name = p?.name ?? '';
    var price = p?.price.toString() ?? '';
    var stock = p?.stock.toString() ?? '';
    Widget field(String label, String value, ValueChanged<String> onChanged,
            {bool number = false}) =>
        TextFormField(
          initialValue: value,
          keyboardType: number ? TextInputType.number : TextInputType.text,
          inputFormatters:
              number ? [FilteringTextInputFormatter.digitsOnly] : null,
          decoration: InputDecoration(labelText: label),
          onChanged: onChanged,
        );
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(p == null ? 'Tambah produk' : 'Ubah produk'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            field('Nama', name, (v) => name = v),
            field('Harga', price, (v) => price = v, number: true),
            field('Stok', stock, (v) => stock = v, number: true),
          ]),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Batal')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Simpan')),
        ],
      ),
    );
    if (ok != true || name.trim().isEmpty) return;
    await store.saveProduct(Product(
        p?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        name.trim(),
        int.tryParse(price) ?? 0,
        int.tryParse(stock) ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(children: [
        for (final p in store.products)
          ListTile(
            title: Text(p.name),
            subtitle: Text('${rupiah(p.price)}, stok ${p.stock}'),
            trailing: const Icon(Icons.edit),
            onTap: () => edit(context, p),
          ),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => edit(context),
        icon: const Icon(Icons.add),
        label: const Text('Tambah produk'),
      ),
    );
  }
}

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key, required this.store});
  final Store store;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final income = store.sales
        .where((s) => (s['time'] as String).startsWith(today))
        .fold<int>(0, (sum, s) => sum + (s['total'] as int));
    return ListView(children: [
      ListTile(
          title: const Text('Penjualan hari ini'),
          subtitle: Text(rupiah(income),
              style: Theme.of(context).textTheme.headlineMedium)),
      const Divider(),
      if (store.sales.isEmpty)
        const ListTile(title: Text('Belum ada transaksi. Mulai dari menu Kasir.')),
      for (final s in store.sales)
        ListTile(
          title: Text(rupiah(s['total'])),
          subtitle: Text(
              '${(s['time'] as String).substring(0, 16).replaceFirst('T', ' ')}\n${(s['items'] as List).join(', ')}'),
          isThreeLine: true,
        ),
    ]);
  }
}
