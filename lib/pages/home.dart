import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_application_1/colors.dart';
import 'package:flutter_application_1/components/components.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            _kartuPenjualan(rupiah),
            const Row(
              spacing: 12,
              children: [
                Expanded(
                  child: _InfoCard(
                    icon: Icons.receipt_long,
                    title: 'Transaksi',
                    value: '24',
                  ),
                ),
                Expanded(
                  child: _InfoCard(
                    icon: Icons.inventory_2,
                    title: 'Produk',
                    value: '128',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Kartu ringkasan penjualan
  Widget _kartuPenjualan(NumberFormat rupiah) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          const RegularText('Penjualan Hari Ini', color: AppColors.white),
          RegularText.bold(
            rupiah.format(1250000),
            color: AppColors.white,
            fontSize: 22,
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Icon(icon, color: AppColors.primary),
          RegularText(title),
          RegularText.bold(value, fontSize: 20),
        ],
      ),
    );
  }
}