import 'package:flutter/material.dart';

import '../models/kafe.dart';

class DetailKafeScreen extends StatefulWidget {
  final Kafe kafe;

  const DetailKafeScreen({super.key, required this.kafe});

  @override
  State<DetailKafeScreen> createState() => _DetailKafeScreenState();
}

class _DetailKafeScreenState extends State<DetailKafeScreen> {
  int fotoAktif = 0;

  @override
  Widget build(BuildContext context) {
    final kafe = widget.kafe;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // FOTO KAFE
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: Colors.white,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  PageView.builder(
                    itemCount: kafe.galeri.length,
                    onPageChanged: (index) {
                      setState(() {
                        fotoAktif = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Image.asset(
                        kafe.galeri[index],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey.shade200,
                            child: const Icon(
                              Icons.broken_image_outlined,
                              size: 60,
                              color: Colors.grey,
                            ),
                          );
                        },
                      );
                    },
                  ),

                  // Indikator foto
                  Positioned(
                    bottom: 16,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        kafe.galeri.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: fotoAktif == index ? 20 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: fotoAktif == index
                                ? Colors.white
                                : Colors.white54,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAMA DAN RATING
                  Text(
                    kafe.nama,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 5),
                      Text(
                        kafe.rating.toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.location_on_outlined,
                        size: 18,
                        color: Colors.grey,
                      ),
                      Text(
                        '${kafe.jarakKm} km',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),
                  const Divider(),

                  // KATEGORI
                  _judulBagian('Kategori'),
                  const SizedBox(height: 8),

                  Chip(
                    label: Text(kafe.kategori),
                    backgroundColor: Colors.brown.shade50,
                    side: BorderSide.none,
                  ),

                  const SizedBox(height: 16),

                  // ALAMAT
                  _judulBagian('Lokasi Kafe'),
                  const SizedBox(height: 8),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Colors.brown,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          kafe.alamat,
                          style: const TextStyle(fontSize: 14, height: 1.5),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // HARGA
                  _judulBagian('Kisaran Harga'),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.payments_outlined, color: Colors.brown),
                      const SizedBox(width: 8),
                      Text(
                        kafe.kisaranHarga,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // DESKRIPSI
                  _judulBagian('Tentang Kafe'),
                  const SizedBox(height: 8),

                  Text(
                    kafe.deskripsi,
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.7,
                      color: Colors.grey.shade700,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // FASILITAS
                  _judulBagian('Fasilitas'),
                  const SizedBox(height: 10),

                  if (kafe.fasilitas.isEmpty)
                    const Text('Informasi fasilitas belum tersedia.')
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: kafe.fasilitas.map((fasilitas) {
                        return Chip(
                          avatar: const Icon(
                            Icons.check_circle_outline,
                            size: 17,
                            color: Colors.brown,
                          ),
                          label: Text(fasilitas),
                          backgroundColor: Colors.brown.shade50,
                          side: BorderSide.none,
                        );
                      }).toList(),
                    ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _judulBagian(String judul) {
    return Text(
      judul,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
