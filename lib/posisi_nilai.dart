import 'dart:io';

List<List<int>> siapkanData() {
  return [
    [5, 10, 15],
    [2, 4, 6, 8],
    [1, 4, 9, 16, 25],
    [3, 4, 5, 6, 7, 8],
  ];
}

void cetakData(List<List<int>> data) {
  print('Isi list:');
  for (int i = 0; i < data.length; i++) {
    print('Baris ${i + 1}: ${data[i].join(' ')}');
  }
}

List<int>? cariPosisi(List<List<int>> data, int nilaiDicari) {
  for (int baris = 0; baris < data.length; baris++) {
    for (int kolom = 0; kolom < data[baris].length; kolom++) {
      if (data[baris][kolom] == nilaiDicari) {
        return [baris + 1, kolom + 1];
      }
    }
  }
  return null;
}

void main() {
  List<List<int>> data = siapkanData();
  cetakData(data);
  print('');

  stdout.write('Masukkan bilangan yang dicari: ');
  String teks = stdin.readLineSync() ?? '';
  int? nilaiDicari = int.tryParse(teks.trim());

  if (nilaiDicari == null) {
    print('Input "$teks" bukan bilangan bulat. Silakan masukkan angka.');
    return;
  }

  List<int>? posisi = cariPosisi(data, nilaiDicari);

  if (posisi == null) {
    print('Bilangan $nilaiDicari tidak ditemukan di dalam list.');
  } else {
    print(
      'Bilangan $nilaiDicari ditemukan di baris ${posisi[0]} kolom ${posisi[1]}',
    );
  }
}
