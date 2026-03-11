// ============================================================================
// LATIHAN 2 - SOAL 4: ABSTRACT CLASS (KELAS ABSTRAK)
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Abstract Class - Bentuk dan Lingkaran
// 
// Deskripsi:
// Program ini mendemonstrasikan konsep Abstract Class dalam OOP.
// Abstract class tidak bisa diinstansiasi dan berisi method abstrak
// yang harus diimplementasikan oleh class turunannya.
// ============================================================================

// Abstract Class: Bentuk
// Abstract class adalah class yang tidak bisa diinstansiasi (tidak bisa dibuat objectnya)
// Menggunakan keyword 'abstract' sebelum class
abstract class Bentuk {
  // Properti
  String? nama;

  // Constructor abstract class
  Bentuk(this.nama);

  // Method abstrak - tidak memiliki implementasi (body)
  // Method ini HARUS diimplementasikan oleh class turunan
  double hitungLuas();

  // Method abstrak untuk menghitung keliling
  double hitungKeliling();

  // Method konkret (memiliki implementasi)
  // Method ini bisa langsung digunakan oleh class turunan
  void tampilkanInfo() {
    print("\n=== Informasi Bentuk ===");
    print("Jenis    : $nama");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("========================");
  }

  // Method konkret lainnya
  void deskripsi() {
    print("Ini adalah bentuk geometri: $nama");
  }
}

// Class Lingkaran - Implementasi dari Abstract Class Bentuk
class Lingkaran extends Bentuk {
  // Properti khusus Lingkaran
  double jariJari;
  static const double pi = 3.14159;

  // Constructor
  Lingkaran(this.jariJari) : super("Lingkaran") {
    print("Lingkaran dengan jari-jari $jariJari cm berhasil dibuat!");
  }

  // Implementasi method abstrak hitungLuas()
  // WAJIB diimplementasikan karena method ini abstrak di parent
  @override
  double hitungLuas() {
    // Rumus luas lingkaran: π × r²
    return pi * jariJari * jariJari;
  }

  // Implementasi method abstrak hitungKeliling()
  @override
  double hitungKeliling() {
    // Rumus keliling lingkaran: 2 × π × r
    return 2 * pi * jariJari;
  }

  // Method tambahan khusus Lingkaran
  double hitungDiameter() {
    return 2 * jariJari;
  }

  // Override method tampilkanInfo() untuk menambahkan info diameter
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Lingkaran ===");
    print("Jari-jari: $jariJari cm");
    print("Diameter : ${hitungDiameter().toStringAsFixed(2)} cm");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("===========================");
  }
}

// Class Persegi - Implementasi dari Abstract Class Bentuk
class Persegi extends Bentuk {
  // Properti khusus Persegi
  double sisi;

  // Constructor
  Persegi(this.sisi) : super("Persegi") {
    print("Persegi dengan sisi $sisi cm berhasil dibuat!");
  }

  // Implementasi method abstrak hitungLuas()
  @override
  double hitungLuas() {
    // Rumus luas persegi: sisi × sisi
    return sisi * sisi;
  }

  // Implementasi method abstrak hitungKeliling()
  @override
  double hitungKeliling() {
    // Rumus keliling persegi: 4 × sisi
    return 4 * sisi;
  }

  // Method tambahan khusus Persegi
  double hitungDiagonal() {
    // Rumus diagonal persegi: sisi × √2
    return sisi * 1.414; // √2 ≈ 1.414
  }

  // Override method tampilkanInfo()
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Persegi ===");
    print("Sisi     : $sisi cm");
    print("Diagonal : ${hitungDiagonal().toStringAsFixed(2)} cm");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("=========================");
  }
}

// Class PersegiPanjang - Implementasi dari Abstract Class Bentuk
class PersegiPanjang extends Bentuk {
  // Properti khusus PersegiPanjang
  double panjang;
  double lebar;

  // Constructor
  PersegiPanjang(this.panjang, this.lebar) : super("Persegi Panjang") {
    print("Persegi Panjang dengan panjang $panjang cm dan lebar $lebar cm berhasil dibuat!");
  }

  // Implementasi method abstrak hitungLuas()
  @override
  double hitungLuas() {
    // Rumus luas persegi panjang: panjang × lebar
    return panjang * lebar;
  }

  // Implementasi method abstrak hitungKeliling()
  @override
  double hitungKeliling() {
    // Rumus keliling persegi panjang: 2 × (panjang + lebar)
    return 2 * (panjang + lebar);
  }

  // Method tambahan khusus PersegiPanjang
  double hitungDiagonal() {
    // Rumus diagonal: √(panjang² + lebar²)
    return (panjang * panjang + lebar * lebar);
  }

  // Override method tampilkanInfo()
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Persegi Panjang ===");
    print("Panjang  : $panjang cm");
    print("Lebar    : $lebar cm");
    print("Diagonal : ${hitungDiagonal().toStringAsFixed(2)} cm");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("==================================");
  }
}

// Class Segitiga - Implementasi dari Abstract Class Bentuk
class Segitiga extends Bentuk {
  // Properti khusus Segitiga
  double alas;
  double tinggi;
  double sisi1;
  double sisi2;
  double sisi3;

  // Constructor
  Segitiga(this.alas, this.tinggi, this.sisi1, this.sisi2, this.sisi3) 
      : super("Segitiga") {
    print("Segitiga dengan alas $alas cm dan tinggi $tinggi cm berhasil dibuat!");
  }

  // Named constructor untuk segitiga sama sisi
  Segitiga.samaSisi(double sisi) 
      : alas = sisi,
        tinggi = (1.732 / 2) * sisi, // tinggi = (√3/2) × sisi
        sisi1 = sisi,
        sisi2 = sisi,
        sisi3 = sisi,
        super("Segitiga Sama Sisi") {
    print("Segitiga Sama Sisi dengan sisi $sisi cm berhasil dibuat!");
  }

  // Implementasi method abstrak hitungLuas()
  @override
  double hitungLuas() {
    // Rumus luas segitiga: 1/2 × alas × tinggi
    return 0.5 * alas * tinggi;
  }

  // Implementasi method abstrak hitungKeliling()
  @override
  double hitungKeliling() {
    // Keliling = jumlah semua sisi
    return sisi1 + sisi2 + sisi3;
  }

  // Override method tampilkanInfo()
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Segitiga ===");
    print("Alas     : $alas cm");
    print("Tinggi   : ${tinggi.toStringAsFixed(2)} cm");
    print("Sisi 1   : $sisi1 cm");
    print("Sisi 2   : $sisi2 cm");
    print("Sisi 3   : $sisi3 cm");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("==========================");
  }
}

// Fungsi main
void main() {
  print("LATIHAN 2 SOAL 4 - ABSTRACT CLASS\n");
  print("="*60);

  // Mencoba membuat object dari abstract class (akan ERROR)
  print("\nCATATAN: Abstract class tidak bisa diinstansiasi!");
  print("Bentuk bentuk = Bentuk('Test'); // ERROR!\n");

  print("="*60);

  // Membuat object dari class yang mengimplementasikan abstract class
  print("\n1. Membuat Object dari Class Turunan:\n");

  Lingkaran lingkaran = Lingkaran(7);
  Persegi persegi = Persegi(10);
  PersegiPanjang persegiPanjang = PersegiPanjang(15, 8);
  Segitiga segitiga = Segitiga(12, 9, 12, 15, 9);
  Segitiga segitigaSamaSisi = Segitiga.samaSisi(10);

  print("\n" + "="*60);

  // Menampilkan informasi setiap bentuk
  print("\n2. Menampilkan Informasi Bentuk:");

  lingkaran.tampilkanInfo();
  persegi.tampilkanInfo();
  persegiPanjang.tampilkanInfo();
  segitiga.tampilkanInfo();
  segitigaSamaSisi.tampilkanInfo();

  print("\n" + "="*60);

  // Demonstrasi polymorphism dengan abstract class
  print("\n3. Polymorphism dengan Abstract Class:");
  print("\nMenyimpan semua bentuk dalam list tipe Bentuk (abstract):\n");

  List<Bentuk> daftarBentuk = [
    lingkaran,
    persegi,
    persegiPanjang,
    segitiga,
    segitigaSamaSisi
  ];

  // Menghitung total luas semua bentuk
  double totalLuas = 0;
  double totalKeliling = 0;

  print("Daftar Bentuk:");
  for (var bentuk in daftarBentuk) {
    double luas = bentuk.hitungLuas();
    double keliling = bentuk.hitungKeliling();
    
    totalLuas += luas;
    totalKeliling += keliling;

    print("- ${bentuk.nama}:");
    print("  Luas     : ${luas.toStringAsFixed(2)} cm²");
    print("  Keliling : ${keliling.toStringAsFixed(2)} cm");
  }

  print("\nStatistik:");
  print("Total Luas     : ${totalLuas.toStringAsFixed(2)} cm²");
  print("Total Keliling : ${totalKeliling.toStringAsFixed(2)} cm");
  print("Rata-rata Luas : ${(totalLuas / daftarBentuk.length).toStringAsFixed(2)} cm²");

  print("\n" + "="*60);

  // Mencari bentuk dengan luas terbesar dan terkecil
  print("\n4. Analisis Bentuk:\n");

  Bentuk terbesar = daftarBentuk[0];
  Bentuk terkecil = daftarBentuk[0];

  for (var bentuk in daftarBentuk) {
    if (bentuk.hitungLuas() > terbesar.hitungLuas()) {
      terbesar = bentuk;
    }
    if (bentuk.hitungLuas() < terkecil.hitungLuas()) {
      terkecil = bentuk;
    }
  }

  print("Bentuk dengan luas TERBESAR:");
  print("${terbesar.nama} = ${terbesar.hitungLuas().toStringAsFixed(2)} cm²");

  print("\nBentuk dengan luas TERKECIL:");
  print("${terkecil.nama} = ${terkecil.hitungLuas().toStringAsFixed(2)} cm²");

  print("\n" + "="*60);

  // Demonstrasi method konkret dari abstract class
  print("\n5. Method Konkret dari Abstract Class:\n");

  print("Memanggil method deskripsi() (method konkret):");
  for (var bentuk in daftarBentuk) {
    bentuk.deskripsi();
  }

  print("\n" + "="*60);

  // Kesimpulan
  print("\nKESIMPULAN ABSTRACT CLASS:\n");
  print("- Abstract class menggunakan keyword 'abstract'");
  print("- Abstract class TIDAK BISA diinstansiasi");
  print("- Berisi method abstrak (tanpa implementasi)");
  print("- Method abstrak HARUS diimplementasikan oleh child class");
  print("- Bisa memiliki method konkret (dengan implementasi)");
  print("- Bisa memiliki properti dan constructor");
  print("- Digunakan sebagai blueprint/template untuk class turunan");
  print("- Memaksa child class mengimplementasikan method tertentu");
  print("- Mendukung polymorphism dan abstraksi");
  print("- Meningkatkan struktur dan konsistensi kode");
}
