import 'package:flutter/material.dart';
import 'cart.dart';
import 'home.dart';
import 'profile.dart';
import 'riwayat.dart';

class ProductItem {
  final String id;
  final String name;
  final String unit;
  final int price;
  final IconData icon;
  int qty;

  ProductItem({
    required this.id,
    required this.name,
    required this.unit,
    required this.price,
    required this.icon,
    this.qty = 0,
  });

  int get subtotal => price * qty;
}

class CatalogPage extends StatefulWidget {
  final List<ProductItem>? items;
  final String ownerName;
  final String email;

  const CatalogPage({
    super.key,
    this.items,
    this.ownerName = 'Taufiik',
    this.email = 'djykstra@gmail.com',
  });

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  late final List<ProductItem> _products = widget.items ??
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

  int get _totalQty =>
      _products.fold<int>(0, (sum, item) => sum + item.qty);

  int get _totalPrice =>
      _products.fold<int>(0, (sum, item) => sum + item.subtotal);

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

  void _addProduct(ProductItem item) {
    setState(() {
      item.qty += 1;
    });
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} ditambahkan ke keranjang (${item.qty})'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _openCart() async {
    await Navigator.push<List<ProductItem>>(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
          items: _products,
          ownerName: widget.ownerName,
          email: widget.email,
        ),
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  void _onBottomNavTap(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(
            ownerName: widget.ownerName,
            email: widget.email,
            initialProducts: _products,
          ),
        ),
      );
    } else if (index == 1) {
      return;
    } else if (index == 2) {
      _openCart();
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RiwayatPage()),
      );
    } else if (index == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfilePage(
            ownerName: widget.ownerName,
            email: widget.email,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryIndigo = Color(0xFF4338CA);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text('Katalog Produk'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF111827),
        elevation: 0.5,
        actions: [
          IconButton(
            tooltip: 'Keranjang',
            onPressed: _openCart,
            icon: Badge(
              isLabelVisible: _totalQty > 0,
              label: Text('$_totalQty'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: _products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.74,
              ),
              itemBuilder: (context, index) {
                final product = _products[index];
                return Card(
                  color: Colors.white,
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Stack(
                              children: [
                                Center(
                                  child: Icon(
                                    product.icon,
                                    size: 46,
                                    color: primaryIndigo,
                                  ),
                                ),
                                if (product.qty > 0)
                                  Positioned(
                                    top: 6,
                                    right: 6,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEDE9FE),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'x${product.qty}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: primaryIndigo,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_formatRupiah(product.price)} / ${product.unit}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF374151),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 36,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryIndigo,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => _addProduct(product),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text(
                              'Tambah',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: primaryIndigo,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$_totalQty Item • ${_formatRupiah(_totalPrice)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: primaryIndigo,
                  ),
                  onPressed: _openCart,
                  child: const Text('Keranjang'),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        selectedItemColor: primaryIndigo,
        unselectedItemColor: const Color(0xFF6B7280),
        onTap: _onBottomNavTap,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Katalog',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: _totalQty > 0,
              label: Text('$_totalQty'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            label: 'Keranjang',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
