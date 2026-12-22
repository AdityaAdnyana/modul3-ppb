import 'dart:io';

void getFPB(int a, int b) {
  if (a < 1 || b < 1) {
    print("Input harus bilangan asli");
    return;
  }
  int curA = a;
  int curB = b;

  while (curB != 0) {
    int sisa = curA % curB;
    curA = curB;
    curB = sisa;
  }
  print("FPB $a dan $b = $curA");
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

  getFPB(a, b);
}
