import 'package:flutter/material.dart';

import '../data/kafe_data.dart';
import '../models/kafe.dart';
import '../theme/app_theme.dart';
import '../widgets/kafe_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _kategori = 'Semua';

  @override
  Widget build(BuildContext context) {
    final daftarKategori = [
      'Semua',
      ...{for (final k in daftarKafe) k.kategori},
    ];

    final hasil = daftarKafe
        .where((k) => _kategori == 'Semua' || k.kategori == _kategori)
        .toList();

    final populer = [...hasil]..sort((a, b) => b.rating.compareTo(a.rating));
    final terdekat = [...hasil]..sort((a, b) => a.jarakKm.compareTo(b.jarakKm));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _judul('Kategori Kafe'),
        const SizedBox(height: 10),
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: daftarKategori.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final kategori = daftarKategori[index];
              return ChoiceChip(
                label: Text(kategori),
                selected: _kategori == kategori,
                onSelected: (_) => setState(() => _kategori = kategori),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        _judul('Kafe Populer'),
        const SizedBox(height: 12),
        ...populer.take(2).map(_kartu),
        const SizedBox(height: 12),
        _judul('Kafe Terdekat'),
        const SizedBox(height: 12),
        ...terdekat.map(_kartu),
      ],
    );
  }

  Widget _judul(String teks) => Text(
    teks,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
    ),
  );

  Widget _kartu(Kafe kafe) => KafeCard(
    kafe: kafe,
    onTap: () {
      // Nanti diganti navigasi ke halaman detail
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(kafe.nama)));
    },
  );
}
