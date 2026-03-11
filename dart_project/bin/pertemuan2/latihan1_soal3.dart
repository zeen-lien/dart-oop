// ============================================================================
// LATIHAN 1 - SOAL 3: CLASS BUKU DENGAN PARAMETERIZED CONSTRUCTOR
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Parameterized Constructor dalam Dart
// 
// Deskripsi:
// Program ini membuat class Buku dengan parameterized constructor.
// Constructor menerima parameter untuk menginisialisasi properti.
// ============================================================================

// Mendefinisikan class Buku
class Buku {
  // Properti dari class Buku
  String? judul;      // Judul buku
  String? pengarang;  // Nama pengarang
  int? tahunTerbit;   // Tahun terbit buku
  double? harga;      // Harga buku

  // Parameterized Constructor
  // Constructor yang menerima parameter untuk menginisialisasi properti
  // Menggunakan keyword 'this' untuk merujuk ke properti class
  Buku(String judul, String pengarang, int tahunTerbit, double harga) {
    // 'this.judul' merujuk ke properti class
    // 'judul' (tanpa this) merujuk ke parameter constructor
    this.judul = judul;
    this.pengarang = pengarang;
    this.tahunTerbit = tahunTerbit;
    this.harga = harga;
    
    print("Buku '$judul' berhasil ditambahkan ke perpustakaan!");
  }

  // Cara penulisan constructor yang lebih singkat (shorthand)
  // Buku(this.judul, this.pengarang, this.tahunTerbit, this.harga);

  // Method untuk menampilkan informasi buku
  void tampilkanInfo() {
    print("\n=== Informasi Buku ===");
    print("Judul       : $judul");
    print("Pengarang   : $pengarang");
    print("Tahun Terbit: $tahunTerbit");
    print("Harga       : Rp ${harga?.toStringAsFixed(0)}");
    print("======================");
  }

  // Method untuk memberikan diskon
  void berikanDiskon(double persenDiskon) {
    if (harga != null) {
      double diskon = harga! * (persenDiskon / 100);
      double hargaBaru = harga! - diskon;
      print("\nDiskon $persenDiskon% diterapkan!");
      print("Harga lama: Rp ${harga?.toStringAsFixed(0)}");
      print("Diskon    : Rp ${diskon.toStringAsFixed(0)}");
      print("Harga baru: Rp ${hargaBaru.toStringAsFixed(0)}");
      harga = hargaBaru;
    }
  }
}

// Fungsi main
void main() {
  print("LATIHAN 1 SOAL 3 - PARAMETERIZED CONSTRUCTOR\n");

  // Membuat object buku1 dengan memberikan nilai pada constructor
  // Nilai langsung diberikan saat object dibuat
  Buku buku1 = Buku(
    "Pemrograman Dart untuk Pemula",
    "Akhmad Khanif Zyen",
    2024,
    150000.0
  );

  // Menampilkan informasi buku1
  buku1.tampilkanInfo();

  // Memberikan diskon
  buku1.berikanDiskon(20);

  print("\n" + "="*50 + "\n");

  // Membuat object buku2
  Buku buku2 = Buku(
    "Flutter: Build Beautiful Apps",
    "Google Developers",
    2023,
    200000.0
  );

  buku2.tampilkanInfo();

  print("\n" + "="*50 + "\n");

  // Membuat object buku3
  Buku buku3 = Buku(
    "Clean Code",
    "Robert C. Martin",
    2008,
    350000.0
  );

  buku3.tampilkanInfo();
  buku3.berikanDiskon(15);

  // Kesimpulan:
  // - Parameterized constructor menerima parameter
  // - Nilai properti diinisialisasi saat object dibuat
  // - Menggunakan 'this' untuk membedakan properti class dan parameter
  // - Lebih efisien karena tidak perlu set nilai satu per satu
  // - Bisa menggunakan shorthand: Buku(this.judul, this.pengarang, ...)
}
