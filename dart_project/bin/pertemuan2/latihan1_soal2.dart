// ============================================================================
// LATIHAN 1 - SOAL 2: CLASS MAHASISWA DENGAN DEFAULT CONSTRUCTOR
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Default Constructor dalam Dart
// 
// Deskripsi:
// Program ini membuat class Mahasiswa dengan default constructor.
// Properti nama dan nim diberi nilai default.
// ============================================================================

// Mendefinisikan class Mahasiswa
class Mahasiswa {
  // Properti dengan nilai default
  // Nilai default diberikan langsung saat deklarasi variabel
  String? nama = "Mahasiswa Baru";  // Nilai default untuk nama
  String? nim = "00000000";         // Nilai default untuk NIM

  // Default Constructor
  // Constructor adalah method khusus yang dipanggil saat object dibuat
  // Default constructor tidak memiliki parameter
  // Jika tidak didefinisikan, Dart akan membuat default constructor otomatis
  Mahasiswa() {
    print("Object Mahasiswa berhasil dibuat!");
    print("Menggunakan Default Constructor\n");
  }

  // Method untuk menampilkan informasi mahasiswa
  void tampilkanInfo() {
    print("=== Data Mahasiswa ===");
    print("Nama : $nama");
    print("NIM  : $nim");
    print("======================\n");
  }

  // Method untuk mengubah data mahasiswa
  void ubahData(String namaBaru, String nimBaru) {
    nama = namaBaru;
    nim = nimBaru;
    print("Data mahasiswa berhasil diubah!");
  }
}

// Fungsi main
void main() {
  print("LATIHAN 1 SOAL 2 - DEFAULT CONSTRUCTOR\n");

  // Membuat object mahasiswa1 tanpa memberikan parameter
  // Default constructor akan dipanggil otomatis
  // Properti akan menggunakan nilai default
  Mahasiswa mahasiswa1 = Mahasiswa();

  // Menampilkan informasi dengan nilai default
  print("Data awal (nilai default):");
  mahasiswa1.tampilkanInfo();

  // Mengubah data mahasiswa
  mahasiswa1.ubahData("Zaini Leon Musthofa Kamal", "A11.2021.13456");

  // Menampilkan informasi setelah diubah
  print("\nData setelah diubah:");
  mahasiswa1.tampilkanInfo();

  // Membuat object mahasiswa2
  Mahasiswa mahasiswa2 = Mahasiswa();
  mahasiswa2.tampilkanInfo();

  // Kesimpulan:
  // - Default constructor tidak memiliki parameter
  // - Nilai default bisa diberikan langsung saat deklarasi variabel
  // - Default constructor dipanggil otomatis saat object dibuat
  // - Jika tidak didefinisikan, Dart membuat default constructor otomatis
}
