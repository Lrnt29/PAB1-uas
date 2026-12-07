import 'package:flutter/material.dart';
import '../models/kafe.dart';

class KafeCard extends StatelessWidget {
  final Kafe kafe;
  final VoidCallback onTap;
  final bool isFavorit;

  const KafeCard({
    super.key,
    required this.kafe,
    required this.onTap,
    this.isFavorit = false,
  });

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  kafe.gambar,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 120,
                    width: double.infinity,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.local_cafe, size: 40),
                  ),
                ),
                if (isFavorit)
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.favorite, size: 16, color: Colors.red),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kafe.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      Text(' ${kafe.rating}'),
                      const SizedBox(width: 12),
                      Icon(Icons.place, size: 16, color: warna.primary),
                      Text(' ${kafe.jarakKm} km'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    kafe.kisaranHarga,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  if (kafe.fasilitas.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      kafe.fasilitas.take(2).join(' • '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: warna.primary),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}