import 'package:flutter/material.dart';

import '../data/kafe_data.dart';
import '../theme/app_theme.dart';
import '../widgets/kafe_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _harga = 'Semua';
  final Set<String> _fasilitas = {};

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final daftarHarga = [
      'Semua',
      ...{for (final k in daftarKafe) k.kisaranHarga},
    ];
    final daftarFasilitas = {for (final k in daftarKafe) ...k.fasilitas};

    final kata = _controller.text.trim().toLowerCase();
    final hasil = daftarKafe.where((k) {
      final cocokKata =
          k.nama.toLowerCase().contains(kata) ||
          k.alamat.toLowerCase().contains(kata);
      final cocokHarga = _harga == 'Semua' || k.kisaranHarga == _harga;
      final cocokFasilitas = _fasilitas.every(k.fasilitas.contains);
      return cocokKata && cocokHarga && cocokFasilitas;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _controller,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Cari nama atau alamat kafe...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _controller.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(_controller.clear),
                    ),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              DropdownButton<String>(
                value: _harga,
                underline: const SizedBox(),
                items: daftarHarga
                    .map((h) => DropdownMenuItem(value: h, child: Text(h)))
                    .toList(),
                onChanged: (nilai) => setState(() => _harga = nilai!),
              ),
              const SizedBox(width: 12),
              ...daftarFasilitas.map(
                (f) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(f),
                    selected: _fasilitas.contains(f),
                    onSelected: (dipilih) => setState(() {
                      dipilih ? _fasilitas.add(f) : _fasilitas.remove(f);
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: hasil.isEmpty
              ? const Center(
                  child: Text(
                    'Tidak ada kafe yang sesuai filter.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: hasil.length,
                  itemBuilder: (context, i) => KafeCard(
                    kafe: hasil[i],
                    onTap: () {}, // nanti ke halaman detail
                  ),
                ),
        ),
      ],
    );
  }
}
