import 'dart:math';

class Lingkaran {
  late double _ruas;

  void setRuas(double value) => _ruas = value.abs();

  double getRuas() => _ruas;

  double hitungLuas() => pi * _ruas * _ruas;
}

void main() {
  var lingkaran1 = Lingkaran();
  lingkaran1.setRuas(-5.0);

  print('Jari-jari yang diatur (setelah validasi): ${lingkaran1.getRuas()}');
  print('Luas Lingkaran: ${lingkaran1.hitungLuas()}');
}
