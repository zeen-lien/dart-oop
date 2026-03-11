// ============================================================================
// LATIHAN 1 - SOAL 1: CLASS MOBIL
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Class dan Object dalam Dart
// 
// Deskripsi:
// Program ini membuat class Mobil dengan properti merk, model, dan tahun.
// Kemudian membuat objek dari class tersebut dan mencetak informasinya.
// ============================================================================

// Mendefinisikan class Mobil
// Class adalah blueprint/template untuk membuat object
class Mobil {
  // Properti/atribut dari class Mobil
  // Tanda ? menandakan bahwa variabel ini bisa bernilai null (nullable)
  String? merk;   // Merk mobil (contoh: Toyota, Honda)
  String? model;  // Model mobil (contoh: Avanza, Civic)
  int? tahun;     // Tahun produksi mobil

  // Method untuk menampilkan informasi mobil
  // Method adalah fungsi yang ada di dalam class
  void tampilkanInfo() {
    print("=== Informasi Mobil ===");
    print("Merk  : $merk");
    print("Model : $model");
    print("Tahun : $tahun");
    print("=======================\n");
  }

  // Method untuk membunyikan klakson
  void klakson() {
    print("Beep! Beep! - $merk $model");
  }
}

// Fungsi main - titik awal eksekusi program
void main() {
  print("LATIHAN 1 SOAL 1 - CLASS MOBIL\n");

  // Membuat object mobil1 dari class Mobil
  // Object adalah instance/contoh nyata dari class
  Mobil mobil1 = Mobil();

  // Mengisi nilai properti object mobil1 menggunakan operator titik (.)
  mobil1.merk = "Toyota";
  mobil1.model = "Avanza";
  mobil1.tahun = 2022;

  // Memanggil method untuk menampilkan informasi
  mobil1.tampilkanInfo();
  mobil1.klakson();

  print("\n");

  // Membuat object mobil2 dengan nilai berbeda
  Mobil mobil2 = Mobil();
  mobil2.merk = "Honda";
  mobil2.model = "Civic";
  mobil2.tahun = 2023;

  // Menampilkan informasi mobil2
  mobil2.tampilkanInfo();
  mobil2.klakson();

  // Kesimpulan:
  // - Class adalah template untuk membuat object
  // - Object adalah instance dari class
  // - Setiap object memiliki properti dan method sendiri
  // - Kita bisa membuat banyak object dari satu class
}
