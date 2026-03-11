// ============================================================================
// LATIHAN 1 - SOAL 4: CLASS SEGITIGA DENGAN NAMED CONSTRUCTOR
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Named Constructor dalam Dart
// 
// Deskripsi:
// Program ini membuat class Segitiga dengan named constructor.
// Named constructor digunakan untuk membuat object berdasarkan jenis segitiga.
// ============================================================================

// Mendefinisikan class Segitiga
class Segitiga {
  // Properti dari class Segitiga
  double? alas;       // Panjang alas segitiga
  double? tinggi;     // Tinggi segitiga
  String? jenis;      // Jenis segitiga (siku-siku, sama sisi, dll)
  double? sisiMiring; // Sisi miring (untuk segitiga siku-siku)

  // Default Constructor
  Segitiga(this.alas, this.tinggi, this.jenis) {
    print("Segitiga $jenis berhasil dibuat!");
  }

  // Named Constructor untuk Segitiga Siku-Siku
  // Named constructor memiliki nama khusus setelah nama class
  // Format: NamaClass.namaConstructor()
  Segitiga.sikuSiku(double alas, double tinggi) {
    this.alas = alas;
    this.tinggi = tinggi;
    this.jenis = "Siku-Siku";
    // Menghitung sisi miring menggunakan teorema Pythagoras: c² = a² + b²
    this.sisiMiring = (alas * alas + tinggi * tinggi).toDouble();
    this.sisiMiring = this.sisiMiring! < 0 ? 0 : this.sisiMiring;
    print("Segitiga Siku-Siku berhasil dibuat!");
  }

  // Named Constructor untuk Segitiga Sama Sisi
  // Segitiga sama sisi memiliki semua sisi sama panjang
  Segitiga.samaSisi(double sisi) {
    this.alas = sisi;
    // Tinggi segitiga sama sisi = (√3/2) × sisi
    this.tinggi = (1.732 / 2) * sisi; // √3 ≈ 1.732
    this.jenis = "Sama Sisi";
    print("Segitiga Sama Sisi berhasil dibuat!");
  }

  // Named Constructor untuk Segitiga Sama Kaki
  // Segitiga sama kaki memiliki dua sisi yang sama panjang
  Segitiga.samaKaki(double sisiSama, double alas) {
    this.alas = alas;
    this.jenis = "Sama Kaki";
    // Menghitung tinggi segitiga sama kaki
    // tinggi = √(sisiSama² - (alas/2)²)
    double setengahAlas = alas / 2;
    this.tinggi = (sisiSama * sisiSama - setengahAlas * setengahAlas);
    this.tinggi = this.tinggi! < 0 ? 0 : this.tinggi;
    print("Segitiga Sama Kaki berhasil dibuat!");
  }

  // Named Constructor untuk Segitiga Sembarang
  Segitiga.sembarang(double alas, double tinggi) {
    this.alas = alas;
    this.tinggi = tinggi;
    this.jenis = "Sembarang";
    print("Segitiga Sembarang berhasil dibuat!");
  }

  // Method untuk menghitung luas segitiga
  // Rumus: Luas = 1/2 × alas × tinggi
  double hitungLuas() {
    return 0.5 * alas! * tinggi!;
  }

  // Method untuk menghitung keliling (untuk segitiga sama sisi)
  double hitungKeliling() {
    if (jenis == "Sama Sisi") {
      return 3 * alas!;
    } else if (jenis == "Siku-Siku" && sisiMiring != null) {
      return alas! + tinggi! + sisiMiring!;
    }
    return 0;
  }

  // Method untuk menampilkan informasi segitiga
  void tampilkanInfo() {
    print("\n=== Informasi Segitiga ===");
    print("Jenis       : $jenis");
    print("Alas        : ${alas?.toStringAsFixed(2)} cm");
    print("Tinggi      : ${tinggi?.toStringAsFixed(2)} cm");
    
    if (sisiMiring != null) {
      print("Sisi Miring : ${sisiMiring?.toStringAsFixed(2)} cm");
    }
    
    print("Luas        : ${hitungLuas().toStringAsFixed(2)} cm²");
    
    if (jenis == "Sama Sisi" || jenis == "Siku-Siku") {
      print("Keliling    : ${hitungKeliling().toStringAsFixed(2)} cm");
    }
    
    print("==========================");
  }
}

// Fungsi main
void main() {
  print("LATIHAN 1 SOAL 4 - NAMED CONSTRUCTOR\n");
  print("="*50);

  // Membuat segitiga siku-siku menggunakan named constructor
  print("\n1. Membuat Segitiga Siku-Siku:");
  Segitiga segitiga1 = Segitiga.sikuSiku(3, 4);
  segitiga1.tampilkanInfo();

  print("\n" + "="*50);

  // Membuat segitiga sama sisi menggunakan named constructor
  print("\n2. Membuat Segitiga Sama Sisi:");
  Segitiga segitiga2 = Segitiga.samaSisi(10);
  segitiga2.tampilkanInfo();

  print("\n" + "="*50);

  // Membuat segitiga sama kaki menggunakan named constructor
  print("\n3. Membuat Segitiga Sama Kaki:");
  Segitiga segitiga3 = Segitiga.samaKaki(13, 10);
  segitiga3.tampilkanInfo();

  print("\n" + "="*50);

  // Membuat segitiga sembarang menggunakan named constructor
  print("\n4. Membuat Segitiga Sembarang:");
  Segitiga segitiga4 = Segitiga.sembarang(8, 6);
  segitiga4.tampilkanInfo();

  print("\n" + "="*50);

  // Membuat segitiga menggunakan default constructor
  print("\n5. Membuat Segitiga dengan Default Constructor:");
  Segitiga segitiga5 = Segitiga(12, 9, "Lancip");
  segitiga5.tampilkanInfo();

  // Kesimpulan:
  // - Named constructor memiliki nama khusus setelah nama class
  // - Format: NamaClass.namaConstructor()
  // - Berguna untuk membuat object dengan cara yang berbeda
  // - Meningkatkan keterbacaan kode
  // - Satu class bisa memiliki banyak named constructor
  // - Named constructor tidak bisa overload seperti di Java/C++
}
