import 'dart:io';

void getKPKVal(int a, int b) {
  if (a < 1 || b < 1) {
    print("Gagal! Bilangan haruslah positif");
    return;
  }

  int curAVal = a;
  int curBVal = b;

  while (curAVal != curBVal) {
    if (curAVal < curBVal) {
      curAVal += a;
    } else {
      curBVal += b;
    }
  }
  print("KPK $a dan $b = $curAVal");
}

void main() {
  print("Bilangan 1: ");
  final int? a = int.tryParse(stdin.readLineSync() ?? '');
  print("Bilangan 2: ");
  final int? b = int.tryParse(stdin.readLineSync() ?? '');

  if (a == null || b == null) {
    print("Input harus berupa bilangan bulat");
    return;
  }

  getKPKVal(a, b);
}
