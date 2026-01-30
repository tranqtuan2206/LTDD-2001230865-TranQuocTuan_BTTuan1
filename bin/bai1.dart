import 'dart:io';

void main() {
  stdout.write('Nhap so luong kem can mua (lon hon 0): ');
  int n = int.parse(stdin.readLineSync()!);
  if (n <= 0) {
    print("So luong kem phai lon hon 0.");
    return; //thoat khoi chuong trinh
  }
  stdout.write('Nhap don gia kem: ');
  double donGia = double.parse(stdin.readLineSync()!);

  double thanhTien = n * donGia;

  if (n > 10) {
    thanhTien *= 0.9; //giam gia 10% (0.9)
  } else if (n >= 5) {
    thanhTien *= 0.95; //giam gia 5% (0.95)
  }
  print('Thanh tien phai tra la: $thanhTien VND');
}