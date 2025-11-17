class pegawai {
  pegawai(this.nama);
  String nama;

  double hitungGaji() {
    return 0;
  }
}

class pegawaiTetap extends pegawai {
  pegawaiTetap(super.nama, this.gajiPokok, this.tunjangan);

  double gajiPokok;
  double tunjangan;

  @override
  double hitungGaji() {
    return gajiPokok + tunjangan;
  }
}

class pegawaiKontrak extends pegawai {
  pegawaiKontrak(super.nama, this.upahHarian, this.hariMasuk);

  double upahHarian;
  int hariMasuk;

  @override
  double hitungGaji() {
    return upahHarian * hariMasuk;
  }
}

void main() {
  List<pegawai> dataPegawai = [
    pegawaiTetap('andi', 2000000, 1000000),
    pegawaiKontrak('john', 3000000, 20),
    pegawaiTetap('narji', 2200000, 1400000),
  ];

  for (var pegawai in dataPegawai) {
    print('nama: ${pegawai.nama}');
    print('gaji: ${pegawai.hitungGaji()} ');
    print('-----------------');
  }
}
