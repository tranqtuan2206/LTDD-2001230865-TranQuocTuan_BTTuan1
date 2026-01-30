import 'dart:io';

bool laSNT(int n) {
  if (n < 2) return false;
  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

void main() {
  List<int> DsSNT = [];
  stdout.write('Nhap so luong phan tu trong danh sach: ');
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    stdout.write('Nhap phan tu thu ${i + 1}: ');
    int val = int.parse(stdin.readLineSync()!);
    DsSNT.add(val);
  }
  //a. Xuat danh sach
  print('Danh sach vua nhap \n');
  print(DsSNT);

  //b. Tinh tong phan tu trong DS
  int tong = 0;
  for (int i = 0; i < DsSNT.length; i++) {
    tong += DsSNT[i];
  }
  print('Tong cac phan tu trong danh sach la: $tong');

  //c. Xuat danh sach SNT
  print('Danh sach so nguyen to:');
  for (int i = 0; i < DsSNT.length; i++) {
    if (laSNT(DsSNT[i])) {
      print('${DsSNT[i]}');
    }
  }
}