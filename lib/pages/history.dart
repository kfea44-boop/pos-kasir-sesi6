import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_application_1/colors.dart';
import 'package:flutter_application_1/components/components.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  // Data dummy riwayat transaksi
  static const List<Map<String, dynamic>> transactions = [
    {'id': 'TRX-001', 'date': '28 Nov 2026, 09:15', 'items': 3, 'total': 51000},
    {'id': 'TRX-002', 'date': '28 Nov 2026, 10:42', 'items': 1, 'total': 28000},
    {'id': 'TRX-003', 'date': '28 Nov 2026, 12:05', 'items': 5, 'total': 96000},
    {'id': 'TRX-004', 'date': '27 Nov 2026, 16:30', 'items': 2, 'total': 38000},
  ];

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
        centerTitle: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: transactions.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final t = transactions[index];
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.secondary),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4,
                    children: [
                      RegularText.semiBold(t['id']),
                      RegularText(t['date']),
                      RegularText('${t['items']} item'),
                    ],
                  ),
                ),
                RegularText.semiBold(
                  rupiah.format(t['total']),
                  color: AppColors.primary,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}