import 'package:flutter/material.dart';
import 'cart.dart';
import 'catalog.dart';
import 'profile.dart';
import 'riwayat.dart';

class HomePage extends StatefulWidget {
  final String ownerName;
  final String email;
  final List<ProductItem>? initialProducts;

  const HomePage({
    super.key,
    this.ownerName = 'Taufik',
    this.email = 'djykstra@gmail.com',
    this.initialProducts,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _navIndex = 0;

  late final List<ProductItem> _cartProducts = widget.initialProducts ??
      [
        ProductItem(
          id: 'PRD-01',
          name: 'Organic Potato',
          unit: 'kg',
          price: 21000,
          icon: Icons.spa_outlined,
          qty: 2,
        ),
        ProductItem(
          id: 'PRD-02',
          name: 'Organic Beans',
          unit: 'kg',
          price: 7000,
          icon: Icons.eco_outlined,
          qty: 1,
        ),
        ProductItem(
          id: 'PRD-03',
          name: 'Organic Purple Cabbage',
          unit: 'kg',
          price: 15000,
          icon: Icons.local_florist_outlined,
          qty: 0,
        ),
        ProductItem(
          id: 'PRD-04',
          name: 'Honey',
          unit: 'pcs',
          price: 54000,
          icon: Icons.water_drop_outlined,
          qty: 0,
        ),
      ];

  int get _totalCartQty =>
      _cartProducts.fold<int>(0, (sum, item) => sum + item.qty);

  int get _totalCartAmount =>
      _cartProducts.fold<int>(0, (sum, item) => sum + item.subtotal);

  String _formatRupiah(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(str[i]);
    }
    return 'Rp ${buffer.toString()}';
  }

  Future<void> _openCatalog() async {
    await Navigator.push<List<ProductItem>>(
      context,
      MaterialPageRoute(
        builder: (context) => CatalogPage(
          items: _cartProducts,
          ownerName: widget.ownerName,
          email: widget.email,
        ),
      ),
    );
    if (mounted) {
      setState(() => _navIndex = 0);
    }
  }

  Future<void> _openCart() async {
    await Navigator.push<List<ProductItem>>(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
          items: _cartProducts,
          ownerName: widget.ownerName,
          email: widget.email,
        ),
      ),
    );
    if (mounted) {
      setState(() => _navIndex = 0);
    }
  }

  Future<void> _openHistory() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RiwayatPage()),
    );
    if (mounted) {
      setState(() => _navIndex = 0);
    }
  }

  Future<void> _openProfile() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfilePage(
          ownerName: widget.ownerName,
          email: widget.email,
        ),
      ),
    );
    if (mounted) {
      setState(() => _navIndex = 0);
    }
  }

  void _onBottomNavTap(int index) {
    setState(() => _navIndex = index);
    switch (index) {
      case 0:
        break;
      case 1:
        _openCatalog();
        break;
      case 2:
        _openCart();
        break;
      case 3:
        _openHistory();
        break;
      case 4:
        _openProfile();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryIndigo = Color(0xFF4338CA);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, ${widget.ownerName}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
            const Text(
              'Semua waktu',
              style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Keranjang',
            onPressed: _openCart,
            icon: Badge(
              isLabelVisible: _totalCartQty > 0,
              label: Text('$_totalCartQty'),
              child: const Icon(
                Icons.shopping_cart_outlined,
                color: Color(0xFF111827),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Profil',
            onPressed: _openProfile,
            icon: const Icon(Icons.person_outline, color: Color(0xFF111827)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: primaryIndigo,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Total Penjualan',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Rp 5.000.000.000',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Transaksi: 300.000',
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          'Produk: 654',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryIndigo,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: _openCatalog,
                    icon: const Icon(Icons.grid_view),
                    label: const Text('Buat penjualan'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: _openCart,
                    icon: const Icon(Icons.shopping_cart),
                    label: Text('Keranjang ($_totalCartQty)'),
                  ),
                ),
              ],
            ),
            if (_totalCartQty > 0) ...[
              const SizedBox(height: 12),
              Card(
                color: const Color(0xFFEDE9FE),
                child: ListTile(
                  leading: const Icon(Icons.shopping_bag, color: primaryIndigo),
                  title: Text(
                    '$_totalCartQty item aktif di keranjang',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Estimasi sementara: ${_formatRupiah(_totalCartAmount)}',
                  ),
                  trailing: TextButton(
                    onPressed: _openCart,
                    child: const Text('Buka'),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            const Text(
              'OPERASIONAL TOKO',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Pesanan hari ini',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('24 order'),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              '3',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('Menunggu', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '5',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('Diproses', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '16',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('Selesai', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Kesehatan stok',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text('Pantau ketersediaan dari 654 produk'),
                    SizedBox(height: 8),
                    Text('6 stok menipis • 2 stok habis'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Transaksi terakhir',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                TextButton(
                  onPressed: _openHistory,
                  child: const Text('Lihat semua'),
                ),
              ],
            ),
            const Card(
              child: ListTile(
                title: Text('#ORD-024'),
                subtitle: Text('Tunai 09.05. Selesai'),
                trailing: Text(
                  'Rp 85.000',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const Card(
              child: ListTile(
                title: Text('#ORD-023'),
                subtitle: Text('QRIS 08.52. Selesai'),
                trailing: Text(
                  'Rp 62.000',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _navIndex,
        selectedItemColor: primaryIndigo,
        unselectedItemColor: const Color(0xFF6B7280),
        onTap: _onBottomNavTap,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: 'Katalog',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: _totalCartQty > 0,
              label: Text('$_totalCartQty'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            activeIcon: Badge(
              isLabelVisible: _totalCartQty > 0,
              label: Text('$_totalCartQty'),
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Keranjang',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
