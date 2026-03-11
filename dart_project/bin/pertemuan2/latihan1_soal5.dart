// ============================================================================
// LATIHAN 1 - SOAL 5: CLASS WARNA DENGAN CONSTANT CONSTRUCTOR
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Constant Constructor dalam Dart
// 
// Deskripsi:
// Program ini membuat class Warna dengan constant constructor.
// Constant constructor digunakan untuk membuat object yang immutable (tidak bisa diubah).
// ============================================================================

// Mendefinisikan class Warna
class Warna {
  // Properti harus final untuk constant constructor
  // final berarti nilai tidak bisa diubah setelah diinisialisasi
  final int red;    // Nilai merah (0-255)
  final int green;  // Nilai hijau (0-255)
  final int blue;   // Nilai biru (0-255)

  // Constant Constructor
  // - Menggunakan keyword 'const' sebelum nama constructor
  // - Semua properti harus final
  // - Tidak boleh memiliki body (isi constructor)
  // - Object yang dibuat dengan const constructor bersifat immutable
  // - Object dengan nilai sama akan memiliki hash code yang sama (memory efficient)
  const Warna(this.red, this.green, this.blue);

  // Named constant constructor untuk warna-warna umum
  // Membuat warna merah
  const Warna.merah() : red = 255, green = 0, blue = 0;

  // Membuat warna hijau
  const Warna.hijau() : red = 0, green = 255, blue = 0;

  // Membuat warna biru
  const Warna.biru() : red = 0, green = 0, blue = 255;

  // Membuat warna kuning
  const Warna.kuning() : red = 255, green = 255, blue = 0;

  // Membuat warna putih
  const Warna.putih() : red = 255, green = 255, blue = 255;

  // Membuat warna hitam
  const Warna.hitam() : red = 0, green = 0, blue = 0;

  // Method untuk mendapatkan kode warna dalam format hex
  String toHex() {
    // Mengkonversi nilai RGB ke format hexadecimal
    String r = red.toRadixString(16).padLeft(2, '0');
    String g = green.toRadixString(16).padLeft(2, '0');
    String b = blue.toRadixString(16).padLeft(2, '0');
    return '#${r.toUpperCase()}${g.toUpperCase()}${b.toUpperCase()}';
  }

  // Method untuk menampilkan informasi warna
  void tampilkanInfo() {
    print("RGB($red, $green, $blue) = ${toHex()}");
  }

  // Method untuk mendapatkan nama warna (jika warna umum)
  String getNamaWarna() {
    if (red == 255 && green == 0 && blue == 0) return "Merah";
    if (red == 0 && green == 255 && blue == 0) return "Hijau";
    if (red == 0 && green == 0 && blue == 255) return "Biru";
    if (red == 255 && green == 255 && blue == 0) return "Kuning";
    if (red == 255 && green == 255 && blue == 255) return "Putih";
    if (red == 0 && green == 0 && blue == 0) return "Hitam";
    return "Warna Custom";
  }
}

// Fungsi main
void main() {
  print("LATIHAN 1 SOAL 5 - CONSTANT CONSTRUCTOR\n");
  print("="*60);

  // Membuat object warna menggunakan constant constructor
  // Keyword 'const' digunakan saat membuat object
  print("\n1. Membuat Warna dengan Constant Constructor:\n");

  const Warna warna1 = Warna(255, 0, 0);
  print("Warna 1: ${warna1.getNamaWarna()} - ");
  warna1.tampilkanInfo();

  const Warna warna2 = Warna(0, 255, 0);
  print("Warna 2: ${warna2.getNamaWarna()} - ");
  warna2.tampilkanInfo();

  const Warna warna3 = Warna(0, 0, 255);
  print("Warna 3: ${warna3.getNamaWarna()} - ");
  warna3.tampilkanInfo();

  print("\n" + "="*60);

  // Membuat warna menggunakan named constant constructor
  print("\n2. Membuat Warna dengan Named Constant Constructor:\n");

  const Warna merah = Warna.merah();
  print("${merah.getNamaWarna()} - ");
  merah.tampilkanInfo();

  const Warna hijau = Warna.hijau();
  print("${hijau.getNamaWarna()} - ");
  hijau.tampilkanInfo();

  const Warna biru = Warna.biru();
  print("${biru.getNamaWarna()} - ");
  biru.tampilkanInfo();

  const Warna kuning = Warna.kuning();
  print("${kuning.getNamaWarna()} - ");
  kuning.tampilkanInfo();

  const Warna putih = Warna.putih();
  print("${putih.getNamaWarna()} - ");
  putih.tampilkanInfo();

  const Warna hitam = Warna.hitam();
  print("${hitam.getNamaWarna()} - ");
  hitam.tampilkanInfo();

  print("\n" + "="*60);

  // Demonstrasi: Object const dengan nilai sama memiliki hash code sama
  print("\n3. Perbandingan Hash Code (Memory Efficiency):\n");

  const Warna merah1 = Warna(255, 0, 0);
  const Warna merah2 = Warna(255, 0, 0);
  
  print("Merah 1 hash code: ${merah1.hashCode}");
  print("Merah 2 hash code: ${merah2.hashCode}");
  print("Apakah sama? ${merah1.hashCode == merah2.hashCode ? 'Ya' : 'Tidak'}");
  print("(Hash code sama = menggunakan memory yang sama)\n");

  // Tanpa const - hash code berbeda
  Warna merah3 = Warna(255, 0, 0);
  Warna merah4 = Warna(255, 0, 0);
  
  print("Merah 3 hash code (tanpa const): ${merah3.hashCode}");
  print("Merah 4 hash code (tanpa const): ${merah4.hashCode}");
  print("Apakah sama? ${merah3.hashCode == merah4.hashCode ? 'Ya' : 'Tidak'}");
  print("(Hash code berbeda = menggunakan memory berbeda)");

  print("\n" + "="*60);

  // Membuat warna custom
  print("\n4. Membuat Warna Custom:\n");

  const Warna ungu = Warna(128, 0, 128);
  print("${ungu.getNamaWarna()} - ");
  ungu.tampilkanInfo();

  const Warna orange = Warna(255, 165, 0);
  print("${orange.getNamaWarna()} - ");
  orange.tampilkanInfo();

  const Warna pink = Warna(255, 192, 203);
  print("${pink.getNamaWarna()} - ");
  pink.tampilkanInfo();

  print("\n" + "="*60);

  // Kesimpulan
  print("\nKESIMPULAN CONSTANT CONSTRUCTOR:\n");
  print("- Constant constructor menggunakan keyword 'const'");
  print("- Semua properti harus 'final'");
  print("- Object yang dibuat bersifat immutable (tidak bisa diubah)");
  print("- Object dengan nilai sama memiliki hash code sama (hemat memory)");
  print("- Berguna untuk membuat object yang nilainya tetap/konstan");
  print("- Meningkatkan performa aplikasi");
}
