import 'dart:io';

int hitungFPB(int a, int b) {
  if (b == 0) {
    return a.abs();
  }
  return hitungFPB(b, a % b);
}

int? bacaBilangan(String label) {
  stdout.write('Masukkan $label: ');
  String teks = stdin.readLineSync() ?? '';
  int? bilangan = int.tryParse(teks.trim());

  if (bilangan == null) {
    print('Input "$teks" bukan bilangan bulat. Silakan masukkan angka.');
  }
  return bilangan;
}

void main() {
  int? bilangan1 = bacaBilangan('Bilangan 1');
  if (bilangan1 == null) return;

  int? bilangan2 = bacaBilangan('Bilangan 2');
  if (bilangan2 == null) return;

  if (bilangan1 == 0 && bilangan2 == 0) {
    print('FPB tidak terdefinisi jika kedua bilangan bernilai 0.');
    return;
  }

  int hasilFPB = hitungFPB(bilangan1, bilangan2);
  print('FPB dari $bilangan1 dan $bilangan2 adalah $hasilFPB');
}
