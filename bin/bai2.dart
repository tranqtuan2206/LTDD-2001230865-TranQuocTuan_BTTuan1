import 'dart:io';

void main() {
  print('Nhap so nguyen duong (> 10): ');
  int n = int.parse(stdin.readLineSync()!);

  while (n < 10) {
    print("Nhap so be hon 10");
    n = int.parse(stdin.readLineSync()!);
  }

  int temp = n;
  int dem = 0;
  int demle = 0;
  int tong = 0;
  bool le = false;

  while (temp != 0) {
    int chuSo = temp % 10;
    dem++; //a. dem chu so co trong n
    tong += chuSo; //b. tinh tong chu so
    if (chuSo % 2 != 0) {
      le = true;
      demle++;
    }
    temp ~/= 10; //lay phan tu cuoi cua n
  }

  print('--Ket qua--');
  print('a. So $n co $dem chu so');
  print('b. Tong cac chu so cua $n la: $tong');

  if (le) {
    print('c. So $n co chu $demle so le');
  } else {
    print('c. khong co so le nao');
  }
}