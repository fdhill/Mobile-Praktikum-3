import 'fpb.dart';

int hitungKPK(int a, int b) {
  int hasil = (a * b) ~/ hitungFPB(a, b);
  return hasil.abs();
}

void main() {
  int? bilangan1 = bacaBilangan('Bilangan 1');
  if (bilangan1 == null) return;

  int? bilangan2 = bacaBilangan('Bilangan 2');
  if (bilangan2 == null) return;

  if (bilangan1 == 0 || bilangan2 == 0) {
    print('KPK hanya bisa dihitung untuk bilangan selain 0.');
    return;
  }

  int hasilKPK = hitungKPK(bilangan1, bilangan2);
  print('KPK dari $bilangan1 dan $bilangan2 adalah $hasilKPK');
}
