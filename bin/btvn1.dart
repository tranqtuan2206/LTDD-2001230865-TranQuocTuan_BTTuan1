import 'dart:io';
import 'dart:math';

void main() {
  List<int> list = [];
  stdout.write('Nhap so luong phan tu trong danh sach: ');
  int n = int.parse(stdin.readLineSync()!);

  //a. tao so ngau nhien tu 5 dem 100
  for (int i = 0; i < n; i++) {
    int val = Random().nextInt(96) + 5; // 5 den 100
    list.add(val);
  }
  print('\nDanh sach vua tao: $list');

  //b. tinh trung binh cong so le trong mang
  double tongLe = 0;
  int demLe = 0;
  for (int i = 0; i < list.length; i++) {
    if (list[i] % 2 != 0) {
      tongLe += list[i];
      demLe++;
    }
  }
  double TBCLe = tongLe / demLe;
  print('Trung binh cong cac so le trong mang la: $TBCLe');

  //c. Kiem tra doi xung
  bool doiXung = true;
  for (int i = 0; i < list.length ~/ 2; i++) {
    // so sánh phần tử đầu và cuối
    if (list[i] != list[list.length - 1 - i]) {
      doiXung = false;
      break;
    }
  }
  print('Danh sach ${doiXung ? "Co" : "Khong"} doii xung.');

  //d. kiem tra tang dan
  bool tangDan = true;
  for (int i = 0; i < list.length - 1; i++) {
    if (list[i] > list[i + 1]) {
      tangDan = false;
      break;
    }
  }
  print('Danh sach ${tangDan ? "Co" : "Khong"} tang dan.');

  //e. tim max
  int Max = list[0];
  for (int i = 1; i < list.length; i++) {
    if (list[i] > Max) {
      Max = list[i];
    }
  }
  print('Gia tri lon nhat trong danh sach la: $Max');

  //d. tim max chan
  int MaxChan = list[0];
  for (int i = 1; i < list.length; i++) {
    if (list[i] > MaxChan && list[i] % 2 == 0) {
      MaxChan = list[i];
    }
  }
  print('Gia tri lon nhat trong danh sach la: $MaxChan');
}