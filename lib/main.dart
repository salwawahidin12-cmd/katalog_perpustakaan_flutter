void main() {
  // Data mahasiswa (minimal 5 orang)
  List<Map<String, dynamic>> dataMahasiswa = [
    {
      'nama': 'Budi Santoso',
      'nilai': [85, 90, 78, 92, 88],
      'absensi': 1,
    },
    {
      'nama': 'Siti Rahayu',
      'nilai': [55, 60, 58, 52, 45],
      'absensi': 2,
    },
    {
      'nama': 'Andi Pratama',
      'nilai': [70, 75, 80, 68, 72],
      'absensi': 0,
    },
    {
      'nama': 'Dewi Lestari',
      'nilai': [80, 85, 60, 65, 70],
      'absensi': 4,
    },
    {
      'nama': 'Eko Wijaya',
      'nilai': [40, 50, 45, 38, 42],
      'absensi': 1,
    },
  ];

  print('=== LAPORAN NILAI MAHASISWA ===\n');

  List<double> semuaRataRata = [];
  int nilaiTertinggi = dataMahasiswa.first['nilai'][0];
  int nilaiTerendah = dataMahasiswa.first['nilai'][0];

  for (var mhs in dataMahasiswa) {
    String nama = mhs['nama'];
    List<int> nilai = List<int>.from(mhs['nilai']);
    int absensi = mhs['absensi'];

    // Menggunakan 3 fungsi yang diminta
    double rataRata = hitungRataRata(nilai);
    String grade = tentukanGrade(rataRata);
    bool isLulus = cekKelulusan(rataRata: rataRata, absensi: absensi);

    semuaRataRata.add(rataRata);

    // Mencari nilai tertinggi dan terendah
    for (int n in nilai) {
      if (n > nilaiTertinggi) nilaiTertinggi = n;
      if (n < nilaiTerendah) nilaiTerendah = n;
    }

    // Menampilkan laporan tiap mahasiswa
    print('Nama       : $nama');
    print('Nilai      : $nilai');
    print('Rata-rata  : ${rataRata.toStringAsFixed(1)}');
    print('Grade      : $grade');
    print('Status     : ${isLulus ? "LULUS" : "TIDAK LULUS"}');
    print('');
  }

  // Hitung rata-rata kelas
  double totalRataRataKelas =
      semuaRataRata.reduce((a, b) => a + b) / semuaRataRata.length;

  // Menampilkan statistik kelas
  print('=== STATISTIK KELAS ===');
  print('Nilai Tertinggi : $nilaiTertinggi');
  print('Nilai Terendah  : $nilaiTerendah');
  print('Rata-rata Kelas : ${totalRataRataKelas.toStringAsFixed(1)}');
}

// === FUNGSI-FUNGSI PENDUKUNG ===

// 1. Fungsi Hitung Rata-Rata
double hitungRataRata(List<int> nilai) {
  if (nilai.isEmpty) return 0.0;
  int total = nilai.reduce((a, b) => a + b);
  return total / nilai.length;
}

// 2. Fungsi Tentukan Grade
String tentukanGrade(double rataRata) {
  if (rataRata >= 85) return 'A';
  if (rataRata >= 75) return 'B';
  if (rataRata >= 65) return 'C';
  if (rataRata >= 50) return 'D';
  return 'E';
}

// 3. Fungsi Cek Kelulusan
bool cekKelulusan({required double rataRata, required int absensi}) {
  return rataRata >= 60 && absensi <= 3;
}
