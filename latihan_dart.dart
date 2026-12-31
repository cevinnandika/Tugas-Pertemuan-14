/// Latihan Dart Fundamental - Pertemuan 14
/// Materi: Class/OOP, Named Parameters, Immutability, dan Sound Null Safety.
///
/// Jalankan melalui terminal:
///   dart run latihan_dart.dart

class Mahasiswa {
  final String nim;
  final String nama;
  final String prodi;

  /// Properti nullable (boleh bernilai null) sesuai prinsip Sound Null Safety.
  final String? catatan;

  /// Constructor dengan named parameters (pola yang sama seperti Widget Flutter).
  const Mahasiswa({
    required this.nim,
    required this.nama,
    required this.prodi,
    this.catatan,
  });

  /// Mengembalikan teks catatan dengan nilai cadangan (operator ??) jika null.
  String get catatanAman => catatan ?? 'Tidak ada catatan';

  /// Mengembalikan panjang karakter catatan secara aman (operator ?.).
  /// Jika catatan bernilai null, hasilnya null tanpa memicu runtime error.
  int? get panjangCatatan => catatan?.length;

  /// Menampilkan informasi mahasiswa ke konsol.
  void tampilkanProfil() {
    print('==========================================');
    print('Nama        : $nama');
    print('NIM         : $nim');
    print('Prodi       : $prodi');
    print('Catatan     : $catatanAman');
    print('Panjang     : ${panjangCatatan ?? 0} karakter (raw ?.length = $panjangCatatan)');

    // Pengecekan eksplisit sebelum mengakses nilai sebagai non-null.
    final teksCatatan = catatan;
    if (teksCatatan != null) {
      print('Huruf Besar : ${teksCatatan.toUpperCase()}');
    } else {
      print('Status      : Belum memiliki catatan akademik.');
    }
  }
}

void main() {
  // Kasus 1: Mahasiswa tanpa catatan (catatan bernilai null).
  const mhsTanpaCatatan = Mahasiswa(
    nim: '241080200122',
    nama: 'Cevin Nur Andika',
    prodi: 'Informatika',
  );

  // Kasus 2: Mahasiswa dengan catatan terisi (catatan non-null).
  const mhsDenganCatatan = Mahasiswa(
    nim: '241080200122',
    nama: 'Cevin Nur Andika',
    prodi: 'Informatika',
    catatan: 'Aktif praktikum Dart & Flutter Pertemuan 14',
  );

  // Koleksi List<Mahasiswa> + perulangan for-in (Slide 7 & 8).
  final List<Mahasiswa> daftarUji = [mhsTanpaCatatan, mhsDenganCatatan];

  print('--- Pengujian Class Mahasiswa & Sound Null Safety ---');
  for (final mhs in daftarUji) {
    mhs.tampilkanProfil();
  }
  print('==========================================');
}
