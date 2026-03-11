// ============================================================================
// LATIHAN 2 - SOAL 2: ENCAPSULATION (ENKAPSULASI)
// ============================================================================
// Nama: Zaini Leon Musthofa Kamal
// Materi: Encapsulation - RekeningBank
// 
// Deskripsi:
// Program ini mendemonstrasikan konsep Encapsulation dalam OOP.
// Properti saldo dibuat private dan hanya bisa diakses melalui getter/setter.
// ============================================================================

// Class RekeningBank dengan Encapsulation
class RekeningBank {
  // Properti private (menggunakan underscore _)
  // Underscore membuat properti hanya bisa diakses dalam library yang sama
  String? _nomorRekening;  // Nomor rekening (private)
  String? _namaPemilik;    // Nama pemilik rekening (private)
  double _saldo = 0.0;     // Saldo rekening (private, tidak bisa diakses langsung)

  // Constructor
  RekeningBank(this._nomorRekening, this._namaPemilik, this._saldo) {
    print("Rekening atas nama '$_namaPemilik' berhasil dibuat!");
    print("Nomor Rekening: $_nomorRekening");
    print("Saldo Awal: Rp ${_formatRupiah(_saldo)}\n");
  }

  // GETTER - Method untuk mengakses properti private
  // Getter menggunakan keyword 'get'
  
  // Getter untuk saldo
  double get saldo => _saldo;

  // Getter untuk nomor rekening
  String? get nomorRekening => _nomorRekening;

  // Getter untuk nama pemilik
  String? get namaPemilik => _namaPemilik;

  // SETTER - Method untuk mengubah properti private
  // Setter menggunakan keyword 'set'
  
  // Setter untuk nama pemilik (dengan validasi)
  set namaPemilik(String? nama) {
    if (nama != null && nama.isNotEmpty) {
      _namaPemilik = nama;
      print("Nama pemilik berhasil diubah menjadi: $nama");
    } else {
      print("ERROR: Nama tidak boleh kosong!");
    }
  }

  // Method SETOR (Deposit) - Menambah saldo
  // Method ini mengenkapsulasi logika penyetoran
  void setor(double jumlah) {
    print("\nTRANSAKSI SETOR");
    print("="*40);
    
    // Validasi: jumlah harus positif
    if (jumlah <= 0) {
      print("GAGAL! Jumlah setoran harus lebih dari 0");
      print("="*40);
      return;
    }

    // Validasi: jumlah maksimal setoran
    if (jumlah > 100000000) {
      print("GAGAL! Setoran maksimal Rp 100.000.000");
      print("="*40);
      return;
    }

    // Proses setoran
    double saldoLama = _saldo;
    _saldo += jumlah;

    // Tampilkan informasi transaksi
    print("Nomor Rekening : $_nomorRekening");
    print("Nama Pemilik   : $_namaPemilik");
    print("Jumlah Setor   : Rp ${_formatRupiah(jumlah)}");
    print("Saldo Sebelum  : Rp ${_formatRupiah(saldoLama)}");
    print("Saldo Sesudah  : Rp ${_formatRupiah(_saldo)}");
    print("Setoran berhasil!");
    print("="*40);
  }

  // Method TARIK (Withdraw) - Mengurangi saldo
  // Method ini mengenkapsulasi logika penarikan
  void tarik(double jumlah) {
    print("\nTRANSAKSI TARIK");
    print("="*40);

    // Validasi: jumlah harus positif
    if (jumlah <= 0) {
      print("GAGAL! Jumlah penarikan harus lebih dari 0");
      print("="*40);
      return;
    }

    // Validasi: saldo tidak cukup
    if (jumlah > _saldo) {
      print("GAGAL! Saldo tidak mencukupi");
      print("Saldo Anda: Rp ${_formatRupiah(_saldo)}");
      print("Jumlah Tarik: Rp ${_formatRupiah(jumlah)}");
      print("Kekurangan: Rp ${_formatRupiah(jumlah - _saldo)}");
      print("="*40);
      return;
    }

    // Validasi: saldo minimum (harus tersisa minimal Rp 50.000)
    if (_saldo - jumlah < 50000) {
      print("GAGAL! Saldo minimum harus Rp 50.000");
      print("Saldo setelah penarikan: Rp ${_formatRupiah(_saldo - jumlah)}");
      print("="*40);
      return;
    }

    // Proses penarikan
    double saldoLama = _saldo;
    _saldo -= jumlah;

    // Tampilkan informasi transaksi
    print("Nomor Rekening : $_nomorRekening");
    print("Nama Pemilik   : $_namaPemilik");
    print("Jumlah Tarik   : Rp ${_formatRupiah(jumlah)}");
    print("Saldo Sebelum  : Rp ${_formatRupiah(saldoLama)}");
    print("Saldo Sesudah  : Rp ${_formatRupiah(_saldo)}");
    print("Penarikan berhasil!");
    print("="*40);
  }

  // Method untuk transfer ke rekening lain
  void transfer(RekeningBank tujuan, double jumlah) {
    print("\nTRANSAKSI TRANSFER");
    print("="*40);

    // Validasi: jumlah harus positif
    if (jumlah <= 0) {
      print("GAGAL! Jumlah transfer harus lebih dari 0");
      print("="*40);
      return;
    }

    // Validasi: saldo tidak cukup (termasuk biaya admin Rp 2.500)
    double biayaAdmin = 2500;
    double totalBiaya = jumlah + biayaAdmin;

    if (totalBiaya > _saldo) {
      print("GAGAL! Saldo tidak mencukupi");
      print("Jumlah Transfer: Rp ${_formatRupiah(jumlah)}");
      print("Biaya Admin    : Rp ${_formatRupiah(biayaAdmin)}");
      print("Total Biaya    : Rp ${_formatRupiah(totalBiaya)}");
      print("Saldo Anda     : Rp ${_formatRupiah(_saldo)}");
      print("="*40);
      return;
    }

    // Proses transfer
    _saldo -= totalBiaya;
    tujuan._saldo += jumlah;

    // Tampilkan informasi transaksi
    print("Dari           : $_namaPemilik ($_nomorRekening)");
    print("Ke             : ${tujuan._namaPemilik} (${tujuan._nomorRekening})");
    print("Jumlah Transfer: Rp ${_formatRupiah(jumlah)}");
    print("Biaya Admin    : Rp ${_formatRupiah(biayaAdmin)}");
    print("Total Biaya    : Rp ${_formatRupiah(totalBiaya)}");
    print("Saldo Anda     : Rp ${_formatRupiah(_saldo)}");
    print("Transfer berhasil!");
    print("="*40);
  }

  // Method untuk cek saldo
  void cekSaldo() {
    print("\nCEK SALDO");
    print("="*40);
    print("Nomor Rekening : $_nomorRekening");
    print("Nama Pemilik   : $_namaPemilik");
    print("Saldo Saat Ini : Rp ${_formatRupiah(_saldo)}");
    print("="*40);
  }

  // Method helper untuk format rupiah
  String _formatRupiah(double nominal) {
    // Format angka dengan pemisah ribuan
    String hasil = nominal.toStringAsFixed(0);
    String formatted = '';
    int counter = 0;
    
    for (int i = hasil.length - 1; i >= 0; i--) {
      if (counter == 3) {
        formatted = '.$formatted';
        counter = 0;
      }
      formatted = hasil[i] + formatted;
      counter++;
    }
    
    return formatted;
  }
}

// Fungsi main
void main() {
  print("LATIHAN 2 SOAL 2 - ENCAPSULATION\n");
  print("="*60);

  // Membuat object rekening bank
  print("\n1. Membuat Rekening Bank:\n");
  RekeningBank rekening1 = RekeningBank(
    "1234567890",
    "Zaini Leon Musthofa Kamal",
    1000000.0
  );

  // Cek saldo awal
  rekening1.cekSaldo();

  print("\n" + "="*60);

  // Melakukan transaksi setor
  print("\n2. Melakukan Transaksi Setor:");
  rekening1.setor(500000);
  rekening1.setor(250000);

  // Coba setor dengan jumlah invalid
  rekening1.setor(-100000);  // Gagal: jumlah negatif
  rekening1.setor(0);         // Gagal: jumlah 0

  print("\n" + "="*60);

  // Melakukan transaksi tarik
  print("\n3. Melakukan Transaksi Tarik:");
  rekening1.tarik(300000);
  rekening1.tarik(200000);

  // Coba tarik dengan jumlah invalid
  rekening1.tarik(2000000);  // Gagal: saldo tidak cukup
  rekening1.tarik(1200000);  // Gagal: saldo minimum

  print("\n" + "="*60);

  // Membuat rekening kedua untuk transfer
  print("\n4. Membuat Rekening Kedua:\n");
  RekeningBank rekening2 = RekeningBank(
    "0987654321",
    "Ahmad Zainuri",
    500000.0
  );

  print("\n" + "="*60);

  // Melakukan transfer
  print("\n5. Melakukan Transfer:");
  rekening1.transfer(rekening2, 100000);

  // Cek saldo kedua rekening
  rekening1.cekSaldo();
  rekening2.cekSaldo();

  print("\n" + "="*60);

  // Demonstrasi Getter
  print("\n6. Mengakses Data dengan Getter:");
  print("\nMenggunakan getter untuk mengakses properti private:");
  print("Nomor Rekening: ${rekening1.nomorRekening}");
  print("Nama Pemilik  : ${rekening1.namaPemilik}");
  print("Saldo         : Rp ${rekening1.saldo}");

  print("\n" + "="*60);

  // Demonstrasi Setter
  print("\n7. Mengubah Data dengan Setter:\n");
  rekening1.namaPemilik = "Zaini Leon M.K.";
  rekening1.namaPemilik = "";  // Gagal: nama kosong

  print("\n" + "="*60);

  // Kesimpulan
  print("\nKESIMPULAN ENCAPSULATION:\n");
  print("- Properti private menggunakan underscore (_)");
  print("- Getter untuk mengakses properti private (get)");
  print("- Setter untuk mengubah properti private (set)");
  print("- Validasi data dilakukan di dalam method");
  print("- Data terlindungi dari akses langsung");
  print("- Meningkatkan keamanan dan integritas data");
  print("- Mudah untuk maintenance dan testing");
  print("- Fleksibel untuk menambahkan logika bisnis");
}
