// ============================================================================
// LATIHAN 2 - SOAL 1: INHERITANCE (PEWARISAN)
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Inheritance - Hewan dan Kucing
// 
// Deskripsi:
// Program ini mendemonstrasikan konsep Inheritance (pewarisan) dalam OOP.
// Class Kucing mewarisi properti dan method dari class Hewan (parent class).
// ============================================================================

// Class Parent (Induk): Hewan
// Class ini adalah superclass/parent class yang akan diwariskan
class Hewan {
  // Properti dari class Hewan
  String? nama;      // Nama hewan
  int? umur;         // Umur hewan dalam tahun
  String? habitat;   // Habitat hewan (darat, air, udara)

  // Constructor class Hewan
  Hewan(this.nama, this.umur, this.habitat) {
    print("Hewan '$nama' berhasil dibuat!");
  }

  // Method suara() - akan di-override oleh child class
  void suara() {
    print("$nama mengeluarkan suara...");
  }

  // Method untuk menampilkan informasi hewan
  void tampilkanInfo() {
    print("\n=== Informasi Hewan ===");
    print("Nama    : $nama");
    print("Umur    : $umur tahun");
    print("Habitat : $habitat");
    print("=======================");
  }

  // Method untuk makan
  void makan() {
    print("$nama sedang makan...");
  }

  // Method untuk tidur
  void tidur() {
    print("$nama sedang tidur...");
  }
}

// Class Child (Anak): Kucing
// Class ini mewarisi (extends) dari class Hewan
// Keyword 'extends' digunakan untuk inheritance
class Kucing extends Hewan {
  // Properti tambahan khusus untuk Kucing
  String? jenisBulu;  // Jenis bulu kucing (panjang, pendek, keriting)
  String? warnaBulu;  // Warna bulu kucing

  // Constructor class Kucing
  // Menggunakan 'super' untuk memanggil constructor parent class
  // super(nama, umur, habitat) memanggil constructor Hewan
  Kucing(String nama, int umur, String habitat, this.jenisBulu, this.warnaBulu)
      : super(nama, umur, habitat) {
    print("Kucing dengan bulu $jenisBulu berhasil dibuat!");
  }

  // Method Override: suara()
  // Mengganti implementasi method suara() dari parent class
  // Annotation @override menandakan method ini meng-override parent
  @override
  void suara() {
    print("$nama berkata: Meong... Meong...");
  }

  // Method Override: tampilkanInfo()
  // Menambahkan informasi tambahan dari child class
  @override
  void tampilkanInfo() {
    // Memanggil method parent menggunakan super
    super.tampilkanInfo();
    // Menambahkan informasi khusus kucing
    print("Jenis Bulu: $jenisBulu");
    print("Warna Bulu: $warnaBulu");
    print("=======================");
  }

  // Method khusus untuk Kucing (tidak ada di parent)
  void bermain() {
    print("$nama sedang bermain dengan bola benang...");
  }

  // Method khusus untuk Kucing
  void memanjat() {
    print("$nama sedang memanjat pohon...");
  }

  // Method khusus untuk Kucing
  void menjilati() {
    print("$nama sedang menjilati bulunya (grooming)...");
  }
}

// Fungsi main
void main() {
  print("LATIHAN 2 SOAL 1 - INHERITANCE\n");
  print("="*60);

  // Membuat object dari class Parent (Hewan)
  print("\n1. Membuat Object Hewan (Parent Class):\n");
  Hewan hewan1 = Hewan("Singa", 5, "Darat");
  hewan1.tampilkanInfo();
  hewan1.suara();
  hewan1.makan();
  hewan1.tidur();

  print("\n" + "="*60);

  // Membuat object dari class Child (Kucing)
  print("\n2. Membuat Object Kucing (Child Class):\n");
  Kucing kucing1 = Kucing("Kitty", 2, "Darat", "Pendek", "Putih");
  
  // Memanggil method yang diwarisi dari parent
  kucing1.tampilkanInfo();  // Override method
  kucing1.suara();          // Override method
  kucing1.makan();          // Method dari parent
  kucing1.tidur();          // Method dari parent
  
  // Memanggil method khusus child
  kucing1.bermain();        // Method khusus Kucing
  kucing1.memanjat();       // Method khusus Kucing
  kucing1.menjilati();      // Method khusus Kucing

  print("\n" + "="*60);

  // Membuat object Kucing lainnya
  print("\n3. Membuat Object Kucing Lainnya:\n");
  Kucing kucing2 = Kucing("Tom", 3, "Darat", "Panjang", "Abu-abu");
  kucing2.tampilkanInfo();
  kucing2.suara();
  kucing2.bermain();

  print("\n" + "="*60);

  // Demonstrasi Polymorphism
  print("\n4. Demonstrasi Polymorphism:\n");
  print("Object Kucing bisa disimpan dalam variabel tipe Hewan:");
  
  // Kucing adalah Hewan (inheritance relationship)
  Hewan hewan2 = Kucing("Garfield", 4, "Darat", "Pendek", "Orange");
  hewan2.tampilkanInfo();
  hewan2.suara();  // Akan memanggil method suara() dari Kucing (override)
  hewan2.makan();
  
  // Tapi tidak bisa memanggil method khusus Kucing
  // hewan2.bermain(); // ERROR! Karena tipe variabel adalah Hewan

  print("\n" + "="*60);

  // Kesimpulan
  print("\nKESIMPULAN INHERITANCE:\n");
  print("- Child class mewarisi semua properti dan method dari parent");
  print("- Menggunakan keyword 'extends' untuk inheritance");
  print("- Keyword 'super' untuk mengakses constructor/method parent");
  print("- Child class bisa menambahkan properti dan method baru");
  print("- Child class bisa meng-override method parent");
  print("- Annotation @override menandakan method override");
  print("- Inheritance membentuk hubungan 'adalah' (Kucing ADALAH Hewan)");
  print("- Menghindari duplikasi kode (code reusability)");
  print("- Membentuk struktur hierarki yang jelas");
}
