class Kafe {
  final String id; 
  final String nama;
  final List<String> galeri;
  final String alamat;
  final String deskripsi;
  final double rating;
  final double jarakKm;
  final String kisaranHarga; 
  final String kategori; 
  final List<String> fasilitas;

  const Kafe({
    required this.id,
    required this.nama,
    required this.galeri,
    required this.alamat,
    required this.deskripsi,
    required this.rating,
    required this.jarakKm,
    required this.kisaranHarga,
    required this.kategori,
    this.fasilitas = const [],
  });

  
  String get gambar => galeri.isNotEmpty ? galeri.first : '';
}