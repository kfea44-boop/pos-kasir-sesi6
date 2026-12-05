import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_application_1/colors.dart';
import 'package:flutter_application_1/components/components.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final rupiah = NumberFormat.currency(
    locale: 'id',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  // Data dummy (tampilan saja, fungsi asli di sesi 7 dan 8)
  final List<Map<String, dynamic>> items = [
    {'name': 'Kopi Susu', 'price': 18000, 'qty': 1, 'image': 'https://picsum.photos/seed/kopi/300/300'},
    {'name': 'Teh Tarik', 'price': 15000, 'qty': 2, 'image': 'https://picsum.photos/seed/teh/300/300'},
    {'name': 'Roti Bakar', 'price': 20000, 'qty': 1, 'image': 'https://picsum.photos/seed/roti/300/300'},
  ];

  int get jumlah => items.fold(0, (s, e) => s + (e['qty'] as int));
  int get subtotal =>
      items.fold(0, (s, e) => s + (e['price'] as int) * (e['qty'] as int));
  int get pajak => (subtotal * 0.11).round();
  int get total => subtotal + pajak;

  void ubahQty(int index, int delta) {
    setState(() {
      items[index]['qty'] += delta;
      if (items[index]['qty'] <= 0) items.removeAt(index);
    });
  }

  void tampilkanDiskon() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              const RegularText.semiBold('Diskon'),
              RegularFormInput(
                controller: TextEditingController(),
                hint: 'Masukkan nominal diskon',
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Terapkan'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pesanan'),
        centerTitle: false,
      ),
      body: items.isEmpty
          ? const Center(child: RegularText('Keranjang masih kosong'))
          : Column(
              children: [
                Expanded(child: _daftarItem()),
                _ringkasan(),
              ],
            ),
    );
  }

  // Daftar barang
  Widget _daftarItem() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.secondary),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            spacing: 12,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  item['image'],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    RegularText.semiBold(item['name']),
                    RegularText(rupiah.format(item['price'])),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => ubahQty(index, -1),
                child: const Icon(Icons.remove_circle_outline,
                    color: AppColors.primary),
              ),
              RegularText.semiBold('${item['qty']}'),
              GestureDetector(
                onTap: () => ubahQty(index, 1),
                child: const Icon(Icons.add_circle_outline,
                    color: AppColors.primary),
              ),
              GestureDetector(
                onTap: () => setState(() => items.removeAt(index)),
                child: const Icon(Icons.delete_outline, color: Colors.red),
              ),
            ],
          ),
        );
      },
    );
  }

  // Detail transaksi + tombol aksi
  Widget _ringkasan() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.secondary)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            _baris('Jumlah Pesanan', '$jumlah item'),
            _baris('Subtotal', rupiah.format(subtotal)),
            _baris('Pajak (PPN 11%)', rupiah.format(pajak)),
            GestureDetector(
              onTap: tampilkanDiskon,
              child: _baris('Diskon', 'Pilih diskon'),
            ),
            const Divider(),
            _baris('Estimasi Tagihan', rupiah.format(total), tebal: true),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Draft'),
                  ),
                ),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => items.clear()),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                    ),
                    child: const Text('Hapus'),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                    ),
                    child: const Text('Lanjutkan'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _baris(String label, String nilai, {bool tebal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        tebal ? RegularText.bold(label) : RegularText(label),
        tebal ? RegularText.bold(nilai) : RegularText(nilai),
      ],
    );
  }
}