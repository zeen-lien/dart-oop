// ============================================================================
// LATIHAN 2 - SOAL 3: POLYMORPHISM (POLIMORFISME)
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Polymorphism - BangunDatar, Persegi, Segitiga
// 
// Deskripsi:
// Program ini mendemonstrasikan konsep Polymorphism dalam OOP.
// Method hitungLuas() di-override oleh class turunan dengan implementasi berbeda.
// ============================================================================

// Class Parent: BangunDatar
// Class dasar untuk semua bangun datar
class BangunDatar {
  // Properti umum untuk bangun datar
  String? nama;

  // Constructor
  BangunDatar(this.nama);

  // Method hitungLuas() - akan di-override oleh child class
  // Ini adalah method yang akan mengalami polymorphism
  double hitungLuas() {
    print("WARNING: Method hitungLuas() belum diimplementasikan");
    return 0.0;
  }

  // Method untuk menampilkan informasi
  void tampilkanInfo() {
    print("\n=== Informasi Bangun Datar ===");
    print("Jenis: $nama");
    print("Luas : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("==============================");
  }
}

// Class Child 1: Persegi
// Mewarisi dari BangunDatar dan meng-override method hitungLuas()
class Persegi extends BangunDatar {
  // Properti khusus Persegi
  double sisi;

  // Constructor
  // Memanggil constructor parent dengan super()
  Persegi(this.sisi) : super("Persegi") {
    print("Persegi dengan sisi $sisi cm berhasil dibuat!");
  }

  // Override method hitungLuas()
  // Rumus luas persegi: sisi × sisi
  @override
  double hitungLuas() {
    return sisi * sisi;
  }

  // Method tambahan untuk menghitung keliling
  double hitungKeliling() {
    return 4 * sisi;
  }

  // Override method tampilkanInfo()
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Persegi ===");
    print("Sisi     : $sisi cm");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("=========================");
  }
}

// Class Child 2: Segitiga
// Mewarisi dari BangunDatar dan meng-override method hitungLuas()
class Segitiga extends BangunDatar {
  // Properti khusus Segitiga
  double alas;
  double tinggi;

  // Constructor
  Segitiga(this.alas, this.tinggi) : super("Segitiga") {
    print("Segitiga dengan alas $alas cm dan tinggi $tinggi cm berhasil dibuat!");
  }

  // Override method hitungLuas()
  // Rumus luas segitiga: 1/2 × alas × tinggi
  @override
  double hitungLuas() {
    return 0.5 * alas * tinggi;
  }

  // Method tambahan untuk menghitung keliling (segitiga siku-siku)
  double hitungKeliling() {
    // Menggunakan teorema Pythagoras untuk sisi miring
    double sisiMiring = (alas * alas + tinggi * tinggi);
    return alas + tinggi + sisiMiring;
  }

  // Override method tampilkanInfo()
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Segitiga ===");
    print("Alas   : $alas cm");
    print("Tinggi : $tinggi cm");
    print("Luas   : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("==========================");
  }
}

// Class Child 3: Lingkaran
// Menambahkan class lain untuk demonstrasi polymorphism lebih lengkap
class Lingkaran extends BangunDatar {
  // Properti khusus Lingkaran
  double jariJari;
  static const double pi = 3.14159;

  // Constructor
  Lingkaran(this.jariJari) : super("Lingkaran") {
    print("Lingkaran dengan jari-jari $jariJari cm berhasil dibuat!");
  }

  // Override method hitungLuas()
  // Rumus luas lingkaran: π × r²
  @override
  double hitungLuas() {
    return pi * jariJari * jariJari;
  }

  // Method tambahan untuk menghitung keliling
  double hitungKeliling() {
    return 2 * pi * jariJari;
  }

  // Override method tampilkanInfo()
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Lingkaran ===");
    print("Jari-jari: $jariJari cm");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("===========================");
  }
}

// Class Child 4: PersegiPanjang
class PersegiPanjang extends BangunDatar {
  // Properti khusus PersegiPanjang
  double panjang;
  double lebar;

  // Constructor
  PersegiPanjang(this.panjang, this.lebar) : super("Persegi Panjang") {
    print("Persegi Panjang dengan panjang $panjang cm dan lebar $lebar cm berhasil dibuat!");
  }

  // Override method hitungLuas()
  // Rumus luas persegi panjang: panjang × lebar
  @override
  double hitungLuas() {
    return panjang * lebar;
  }

  // Method tambahan untuk menghitung keliling
  double hitungKeliling() {
    return 2 * (panjang + lebar);
  }

  // Override method tampilkanInfo()
  @override
  void tampilkanInfo() {
    print("\n=== Informasi Persegi Panjang ===");
    print("Panjang  : $panjang cm");
    print("Lebar    : $lebar cm");
    print("Luas     : ${hitungLuas().toStringAsFixed(2)} cm²");
    print("Keliling : ${hitungKeliling().toStringAsFixed(2)} cm");
    print("==================================");
  }
}

// Fungsi helper untuk mendemonstrasikan polymorphism
void hitungDanTampilkanLuas(BangunDatar bangun) {
  print("\nMenghitung luas ${bangun.nama}...");
  bangun.tampilkanInfo();
}

// Fungsi main
void main() {
  print("LATIHAN 2 SOAL 3 - POLYMORPHISM\n");
  print("="*60);

  // Membuat object dari berbagai class turunan
  print("\n1. Membuat Object Bangun Datar:\n");
  
  Persegi persegi = Persegi(10);
  Segitiga segitiga = Segitiga(8, 6);
  Lingkaran lingkaran = Lingkaran(7);
  PersegiPanjang persegiPanjang = PersegiPanjang(12, 5);

  print("\n" + "="*60);

  // Menampilkan informasi masing-masing bangun
  print("\n2. Menampilkan Informasi Bangun Datar:");
  
  persegi.tampilkanInfo();
  segitiga.tampilkanInfo();
  lingkaran.tampilkanInfo();
  persegiPanjang.tampilkanInfo();

  print("\n" + "="*60);

  // Demonstrasi Polymorphism
  // Semua object disimpan dalam list dengan tipe parent class
  print("\n3. Demonstrasi Polymorphism:");
  print("\nMenyimpan semua bangun dalam list tipe BangunDatar:\n");

  List<BangunDatar> daftarBangun = [
    persegi,
    segitiga,
    lingkaran,
    persegiPanjang
  ];

  // Memanggil method hitungLuas() untuk setiap bangun
  // Method yang dipanggil adalah method dari class masing-masing (polymorphism)
  print("Menghitung luas semua bangun:");
  for (var bangun in daftarBangun) {
    print("- ${bangun.nama}: ${bangun.hitungLuas().toStringAsFixed(2)} cm²");
  }

  print("\n" + "="*60);

  // Demonstrasi polymorphism dengan fungsi
  print("\n4. Polymorphism dengan Fungsi:");
  print("\nMenggunakan fungsi yang menerima parameter tipe BangunDatar:");

  hitungDanTampilkanLuas(Persegi(15));
  hitungDanTampilkanLuas(Segitiga(10, 8));
  hitungDanTampilkanLuas(Lingkaran(5));
  hitungDanTampilkanLuas(PersegiPanjang(20, 10));

  print("\n" + "="*60);

  // Perbandingan luas
  print("\n5. Perbandingan Luas Bangun Datar:\n");

  Persegi p1 = Persegi(10);
  Segitiga s1 = Segitiga(10, 10);
  Lingkaran l1 = Lingkaran(10);

  print("Dengan ukuran yang sama (10 cm):");
  print("- Luas Persegi (sisi 10)        : ${p1.hitungLuas().toStringAsFixed(2)} cm²");
  print("- Luas Segitiga (alas 10, t 10) : ${s1.hitungLuas().toStringAsFixed(2)} cm²");
  print("- Luas Lingkaran (r 10)         : ${l1.hitungLuas().toStringAsFixed(2)} cm²");

  // Mencari bangun dengan luas terbesar
  List<BangunDatar> perbandingan = [p1, s1, l1];
  BangunDatar terbesar = perbandingan[0];
  
  for (var bangun in perbandingan) {
    if (bangun.hitungLuas() > terbesar.hitungLuas()) {
      terbesar = bangun;
    }
  }

  print("\nBangun dengan luas terbesar: ${terbesar.nama}");
  print("Luas: ${terbesar.hitungLuas().toStringAsFixed(2)} cm²");

  print("\n" + "="*60);

  // Kesimpulan
  print("\nKESIMPULAN POLYMORPHISM:\n");
  print("- Polymorphism = 'banyak bentuk'");
  print("- Method yang sama, implementasi berbeda");
  print("- Menggunakan @override untuk override method parent");
  print("- Object child bisa disimpan dalam variabel tipe parent");
  print("- Method yang dipanggil sesuai tipe object aslinya");
  print("- Meningkatkan fleksibilitas kode");
  print("- Memudahkan pemeliharaan dan perluasan kode");
  print("- Mendukung prinsip Open/Closed (open for extension, closed for modification)");
}
