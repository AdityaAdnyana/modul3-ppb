import 'dart:io';

List<List<int>> listEmpatBaris = <List<int>>[];

void addKelipatanLima(int nilaiAwal, int jumlahYangDitambah) {
  if (nilaiAwal % 5 != 0) {
    print('Nilai Awal Bukan Kelipatan 5');
    return;
  }

  int curVal = nilaiAwal;
  List<int> baris = <int>[];

  for (int i = 0; i < jumlahYangDitambah; i++) {
    baris.add(curVal);
    curVal += 5;
  }
  listEmpatBaris.add(baris);
  print("Berhasil Menambahkan Kelipatan 5 Kedalam List");
}

void addBilanganGenap(int nilaiAwal, int jumlahYangDitambah) {
  if (nilaiAwal % 2 != 0) {
    print('Nilai Awal Bukan Kelipatan 2');
    return;
  }

  int curVal = nilaiAwal;
  List<int> baris = <int>[];

  for (int i = 0; i < jumlahYangDitambah; i++) {
    baris.add(curVal);
    curVal += 2;
  }
  listEmpatBaris.add(baris);
  print("Berhasil Menambahkan Kelipatan 2 Kedalam List");
}

void addBilanganKuadratDariBilanganAsli(int nilaiAwal, int jumlahYangDitambah) {
  if (nilaiAwal <= 0) {
    print('Nilai Awal Bukan Bilangan Asli');
    return;
  }

  int curVal = nilaiAwal;
  List<int> baris = <int>[];

  for (int i = 0; i < jumlahYangDitambah; i++) {
    int kuadratAsli = curVal * curVal;
    baris.add(kuadratAsli);
    curVal++;
  }
  listEmpatBaris.add(baris);
  print("Berhasil Menambahkan Kuadrat Bilangan Asli Kedalam List");
}

void addBilanganAsli(int nilaiAwal, int jumlahYangDitambah) {
  if (nilaiAwal <= 0) {
    print('Nilai Awal Bukan Bilangan Asli');
    return;
  }

  int curVal = nilaiAwal;
  List<int> baris = <int>[];

  for (int i = 0; i < jumlahYangDitambah; i++) {
    baris.add(curVal);
    curVal++;
  }
  listEmpatBaris.add(baris);
  print("Berhasil Menambahkan Bilangan Asli Kedalam List");
}

void cetakList(List<List<int>> list) {
  for (List<int> baris in list) {
    print(baris.join(' '));
  }
}

void searchNumberInList(int x, List<List<int>> list) {
  final List<String> posisi = [];
  for (int i = 0; i < list.length; i++) {
    for (int j = 0; j < list[i].length; j++) {
      if (list[i][j] == x) {
        posisi.add("baris ${i + 1} kolom ${j + 1}");
      }
    }
  }

  if (posisi.isEmpty) {
    print("$x tidak ditemukan di dalam List");
  } else {
    print("$x berada di:\n${posisi.join('\n')}");
  }
}

void main() {
  addKelipatanLima(5, 3);
  addBilanganGenap(2, 4);
  addBilanganKuadratDariBilanganAsli(1, 5);
  addBilanganAsli(3, 6);
  cetakList(listEmpatBaris);

  print("Bilangan yang dicari: ");
  final int? x = int.tryParse(stdin.readLineSync() ?? '');

  if (x == null) {
    print("Input harus berupa bilangan bulat");
    return;
  }

  searchNumberInList(x, listEmpatBaris);
}
