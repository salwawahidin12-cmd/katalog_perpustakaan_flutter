import 'package:flutter/material.dart';

// =============================================================================
// FUNGSI & LOGIK (Kriteria 20%)
// =============================================================================

// Fungsi kategori rating menggunakan kontrol alur if/else
String kategoriRating(double rating) {
  if (rating >= 4.5) {
    return 'Sangat Baik';
  } else if (rating >= 3.5) {
    return 'Baik';
  } else {
    return 'Cukup';
  }
}

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: KatalogScreen(),
  ));
}

// =============================================================================
// HALAMAN KATALOG (MAIN SCREEN)
// =============================================================================

class KatalogScreen extends StatefulWidget {
  const KatalogScreen({super.key});

  @override
  State<KatalogScreen> createState() => _KatalogScreenState();
}

class _KatalogScreenState extends State<KatalogScreen> {
  // Data List<Map<String, dynamic>> minimal 6 buku (Kriteria 15% & 25%)
  final List<Map<String, dynamic>> _buku = [
    {'judul': 'Dart & Flutter', 'pengarang': 'Erico', 'tahunTerbit': 2022, 'rating': 4.8, 'tersedia': true, 'genre': 'Teknologi'},
    {'judul': 'Algoritma', 'pengarang': 'Rinaldi', 'tahunTerbit': 2020, 'rating': 4.3, 'tersedia': false, 'genre': 'Teknologi'},
    {'judul': 'Laskar Pelangi', 'pengarang': 'Andrea', 'tahunTerbit': 2005, 'rating': 4.7, 'tersedia': true, 'genre': 'Novel'},
    {'judul': 'Bumi', 'pengarang': 'Tere Liye', 'tahunTerbit': 2014, 'rating': 4.2, 'tersedia': true, 'genre': 'Novel'},
    {'judul': 'Jaringan Komputer', 'pengarang': 'Tanenbaum', 'tahunTerbit': 2018, 'rating': 3.4, 'tersedia': false, 'genre': 'Pendidikan'},
    {'judul': 'Filosofi Teras', 'pengarang': 'Henry', 'tahunTerbit': 2018, 'rating': 4.6, 'tersedia': true, 'genre': 'Filsafat'},
  ];

  String _cari = '';

  @override
  Widget build(BuildContext context) {
    // Implementasi Set<String> untuk genre unik (Kriteria 25%)
    final Set<String> genreSet = _buku.map((b) => b['genre'].toString()).toSet();

    // Filter list menggunakan .where() (Kriteria 25%)
    final terfilter = _buku.where((b) {
      final judulLower = b['judul'].toString().toLowerCase();
      return judulLower.contains(_cari.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Perpustakaan Mini'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // TextField pencarian
            TextField(
              decoration: const InputDecoration(
                labelText: 'Cari Judul Buku',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _cari = v),
            ),
            const SizedBox(height: 10),

            // Wrap & Chip dari Set Genre
            Wrap(
              spacing: 6,
              children: genreSet.map((g) => Chip(label: Text(g))).toList(),
            ),
            const SizedBox(height: 10),

            // ListView.builder + Card
            Expanded(
              child: terfilter.isEmpty
                  ? const Center(child: Text('Buku tidak ditemukan.'))
                  : ListView.builder(
                      itemCount: terfilter.length,
                      itemBuilder: (context, i) {
                        final b = terfilter[i];
                        return Card(
                          child: ListTile(
                            title: Text(
                              b['judul'].toString(),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              '${b['pengarang']} (${b['tahunTerbit']})\nRating: ${b['rating']} - ${kategoriRating(b['rating'] as double)}',
                            ),
                            // Ternary operator untuk badge status (Kriteria 15%)
                            trailing: Text(
                              (b['tersedia'] as bool) ? 'Tersedia' : 'Dipinjam',
                              style: TextStyle(
                                color: (b['tersedia'] as bool) ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => DetailScreen(buku: b)),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// HALAMAN DETAIL BUKU (DETAIL SCREEN)
// =============================================================================

class DetailScreen extends StatefulWidget {
  final Map<String, dynamic> buku;
  const DetailScreen({super.key, required this.buku});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Variable Nullable String? (Kriteria 15%)
  String? catatanPeminjam;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.buku['judul'].toString())),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Penulisan yang sudah diperbaiki
          children: [
            Text(
              widget.buku['judul'].toString(),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Pengarang: ${widget.buku['pengarang']}'),
            Text('Tahun Terbit: ${widget.buku['tahunTerbit']}'),
            Text('Rating: ${widget.buku['rating']} (${kategoriRating(widget.buku['rating'] as double)})'),
            Text('Status: ${(widget.buku['tersedia'] as bool) ? "Tersedia" : "Dipinjam"}'),
            
            const Divider(height: 30),

            // Null Safety dengan Operator Null-Coalescing (??) (Kriteria 15%)
            Text(
              'Catatan Peminjam: ${catatanPeminjam ?? "(Tidak ada catatan)"}',
              style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}