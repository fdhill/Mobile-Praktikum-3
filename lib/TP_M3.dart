List<List<int>> buatMatriks(int a, int b) {
  List<List<int>> matriks = [];
  int angka = 1;
  for (int i = 0; i < a; i++) {
    List<int> baris = [];
    for (int j = 0; j < b; j++) {
      baris.add(angka);
      angka++;
    }
    matriks.add(baris);
  }
  return matriks;
}

void cetakMatriks(List<List<int>> matriks) {
  for (var baris in matriks) {
    print(baris.join(' '));
  }
}

List<List<int>> transposeMatriks(List<List<int>> matriks) {
  int baris = matriks.length;
  int kolom = matriks[0].length;
  List<List<int>> hasil = [];
  for (int j = 0; j < kolom; j++) {
    List<int> barisBaru = [];
    for (int i = 0; i < baris; i++) {
      barisBaru.add(matriks[i][j]);
    }
    hasil.add(barisBaru);
  }
  return hasil;
}

void main() {
  int a = 3;
  int b = 2;

  print('Matriks A X B');
  print('A : $a');
  print('B : $b');

  List<List<int>> matriks = buatMatriks(a, b);
  print('Ukuran matriks : ${matriks.length} x ${matriks[0].length}');
  print('Isi matriks : ');
  cetakMatriks(matriks);

  print('Transpose Matriks');
  List<List<int>> transpose = transposeMatriks(matriks);
  print('Ukuran transpose : ${transpose.length} x ${transpose[0].length}');
  cetakMatriks(transpose);
}
