import 'package:flutter/material.dart';

import '../data/kafe_data.dart';
import '../models/kafe.dart';
import '../models/user_model.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/kafe_card.dart';
import 'detail_cafe_screen.dart';

class EksplorScreen extends StatefulWidget {
  final UserModel? user;

  const EksplorScreen({super.key, this.user});

  @override
  State<EksplorScreen> createState() => _EksplorScreenState();
}

class _EksplorScreenState extends State<EksplorScreen> {
  final kategoriList = const [
    'Semua',
    'Tenang / Kerja',
    'Nongkrong',
    'Outdoor',
    'Dessert',
  ];
  String kategoriDipilih = 'Semua';

  List<Kafe> get kafeTersaring => kategoriDipilih == 'Semua'
      ? daftarKafe
      : daftarKafe.where((k) => k.kategori == kategoriDipilih).toList();

  List<Kafe> get kafeTerdekat {
    final list = [...kafeTersaring];
    list.sort((a, b) => a.jarakKm.compareTo(b.jarakKm));
    return list;
  }

  List<Kafe> get kafePopuler {
    final list = [...kafeTersaring];
    list.sort((a, b) => b.rating.compareTo(a.rating));
    return list;
  }

  List<Kafe> get kafeBanner {
    final list = [...daftarKafe];
    list.sort((a, b) => b.rating.compareTo(a.rating));
    return list.take(3).toList();
  }

  List<Kafe> get kafeRekomendasi {
    final pref = widget.user?.preferensi['kategori'] as String?;
    if (pref == null) return [];
    return daftarKafe.where((k) => k.kategori == pref).toList();
  }

  bool _isFavorit(Kafe kafe) =>
      widget.user?.daftarFavorit.contains(kafe.id) ?? false;

  Future<void> _refresh() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() {});
  }

  void bukaDetail(Kafe kafe) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailKafeScreen(kafe: kafe)),
    );
  }

  Widget _barisHorizontal(List<Kafe> data) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: data.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => SizedBox(
          width: 200,
          child: KafeCard(
            kafe: data[i],
            isFavorit: _isFavorit(data[i]),
            onTap: () => bukaDetail(data[i]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final terdekat = kafeTerdekat;
    final populer = kafePopuler;
    final rekomendasi = kafeRekomendasi;
    final nama = widget.user?.nama;

    return Scaffold(
      appBar: AppBar(title: const Text('Eksplor Kafe')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama == null ? 'Temukan kafe favoritmu' : 'Halo, $nama',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Kafe di sekitar Palembang',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            BannerCarousel(items: kafeBanner, onTap: bukaDetail),
            const SizedBox(height: 12),

            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: kategoriList.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final nama = kategoriList[i];
                  return ChoiceChip(
                    label: Text(nama),
                    selected: nama == kategoriDipilih,
                    onSelected: (_) => setState(() => kategoriDipilih = nama),
                  );
                },
              ),
            ),

            if (kategoriDipilih == 'Semua' && rekomendasi.isNotEmpty) ...[
              const _JudulSection('Rekomendasi untuk kamu'),
              _barisHorizontal(rekomendasi),
            ],

            if (terdekat.isEmpty)
              const Padding(
                padding: EdgeInsets.all(40),
                child: Center(child: Text('Belum ada kafe di kategori ini')),
              )
            else ...[
              const _JudulSection('Terdekat'),
              _barisHorizontal(terdekat),
              const _JudulSection('Rating Tertinggi'),
              ...populer.map(
                (k) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: KafeCard(
                    kafe: k,
                    isFavorit: _isFavorit(k),
                    onTap: () => bukaDetail(k),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _JudulSection extends StatelessWidget {
  final String teks;
  const _JudulSection(this.teks);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(teks, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
