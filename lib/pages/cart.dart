import 'package:flutter/material.dart';
import 'catalog.dart';
import 'home.dart';
import 'profile.dart';
import 'riwayat.dart';

class CartPage extends StatefulWidget {
  final List<ProductItem> items;
  final String ownerName;
  final String email;

  const CartPage({
    super.key,
    required this.items,
    this.ownerName = 'Taufik',
    this.email = 'djykstra@gmail.com',
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int _discountAmount = 0;
  final int _taxAmount = 0;

  List<ProductItem> get _cartItems =>
      widget.items.where((item) => item.qty > 0).toList();

  int get _totalQty =>
      _cartItems.fold<int>(0, (sum, item) => sum + item.qty);

  int get _subtotal =>
      _cartItems.fold<int>(0, (sum, item) => sum + item.subtotal);

  int get _estimatedBill =>
      (_subtotal - _discountAmount + _taxAmount).clamp(0, 999999999);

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

  void _updateQty(ProductItem item, int delta) {
    setState(() {
      final nextQty = item.qty + delta;
      item.qty = nextQty < 0 ? 0 : nextQty;
      if (_subtotal == 0) {
        _discountAmount = 0;
      } else if (_discountAmount > _subtotal) {
        _discountAmount = _subtotal;
      }
    });
  }

  void _openDiscountDialog() {
    final controller = TextEditingController(text: '$_discountAmount');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tentukan Nilai Diskon'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Nominal Diskon (Rp)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final parsed = int.tryParse(controller.text.trim()) ?? 0;
              setState(() {
                _discountAmount = parsed.clamp(0, _subtotal);
              });
              Navigator.pop(ctx);
            },
            child: const Text('Terapkan'),
          ),
        ],
      ),
    );
  }

  void _onBottomNavTap(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(
            ownerName: widget.ownerName,
            email: widget.email,
            initialProducts: widget.items,
          ),
        ),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => CatalogPage(
            items: widget.items,
            ownerName: widget.ownerName,
            email: widget.email,
          ),
        ),
      );
    } else if (index == 2) {
      return;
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
        title: const Text('Keranjang Belanja'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF111827),
        elevation: 0.5,
      ),
      body: Column(
        children: [
          Expanded(
            child: _cartItems.isEmpty
                ? const Center(
                    child: Text(
                      'Keranjang masih kosong. Silakan tambah produk dari katalog.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF6B7280)),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(14),
                    itemCount: _cartItems.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = _cartItems[index];
                      return Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEDE9FE),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(item.icon, color: primaryIndigo),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${_formatRupiah(item.price)} / ${item.unit}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Subtotal: ${_formatRupiah(item.subtotal)}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: primaryIndigo,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () => _updateQty(item, -1),
                                    icon: const Icon(Icons.remove_circle_outline),
                                  ),
                                  Text(
                                    '${item.qty}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => _updateQty(item, 1),
                                    icon: const Icon(Icons.add_circle_outline),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Detail Transaksi',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _subtotal > 0 ? _openDiscountDialog : null,
                      icon: const Icon(Icons.discount_outlined, size: 18),
                      label: const Text('+ Diskon'),
                    ),
                  ],
                ),
                _summaryRow('Jumlah pesanan', '$_totalQty'),
                _summaryRow('Subtotal', _formatRupiah(_subtotal)),
                _summaryRow('Pajak', _formatRupiah(_taxAmount)),
                _summaryRow('Diskon', _formatRupiah(_discountAmount)),
                const Divider(height: 18),
                _summaryRow(
                  'Estimasi Tagihan',
                  _formatRupiah(_estimatedBill),
                  isBold: true,
                ),
                _summaryRow(
                  'Total Bayar',
                  _formatRupiah(_estimatedBill),
                  isBold: true,
                  valueColor: primaryIndigo,
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryIndigo,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: _estimatedBill == 0
                        ? null
                        : () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Pesanan diproses • Total Bayar ${_formatRupiah(_estimatedBill)}',
                                ),
                              ),
                            );
                          },
                    child: const Text(
                      'Lanjutkan',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,
        selectedItemColor: primaryIndigo,
        unselectedItemColor: const Color(0xFF6B7280),
        onTap: _onBottomNavTap,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            label: 'Katalog',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: _totalQty > 0,
              label: Text('$_totalQty'),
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
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isBold ? 15 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: const Color(0xFF374151),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isBold ? 16 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: valueColor ?? const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}
