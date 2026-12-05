import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_application_1/colors.dart';
import 'package:flutter_application_1/components/components.dart';
import 'package:flutter_application_1/pages/card_product.dart';
import 'package:flutter_application_1/pages/cart.dart';

// Data dummy (minimal 4 produk)
const List<Map<String, dynamic>> products = [
  {'name': 'Kopi Susu', 'price': 18000, 'image': 'https://picsum.photos/seed/kopi/300/300'},
  {'name': 'Teh Tarik', 'price': 15000, 'image': 'https://picsum.photos/seed/teh/300/300'},
  {'name': 'Roti Bakar', 'price': 20000, 'image': 'https://picsum.photos/seed/roti/300/300'},
  {'name': 'Nasi Goreng', 'price': 28000, 'image': 'https://picsum.photos/seed/nasi/300/300'},
];

// StatefulWidget karena RegularFormInput wajib controller
class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasir'),
        centerTitle: false,
      ),
      body: Column(
        children: [
          _searchBar(),
          Expanded(child: _gridProduk()),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _keranjang(),
    );
  }

  // Search bar
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: RegularFormInput(
        controller: searchController,
        hint: 'Cari nama barang atau SKU',
        prefix: const Icon(Icons.search, size: 22),
      ),
    );
  }

  // Grid produk
  Widget _gridProduk() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 3 / 4,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];
        return CardProduct(
          name: p['name'],
          price: p['price'],
          imageUrl: p['image'],
        );
      },
    );
  }

  // Keranjang melayang
  Widget _keranjang() {
    final rupiah = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CheckoutPage()),
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              spacing: 12,
              children: [
                const Icon(Icons.shopping_cart, color: AppColors.white),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const RegularText.semiBold('3 Item',
                          color: AppColors.white),
                      RegularText.semiBold(
                        rupiah.format(45000),
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.white),
              ],
            ),
          ),
        ),
      ],
    );
  }
}