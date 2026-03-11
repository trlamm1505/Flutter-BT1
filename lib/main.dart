import 'dart:io';
import 'dart:convert';

String formatSo(double n) {
  String s = n.toStringAsFixed(0);
  StringBuffer result = StringBuffer();
  int count = 0;
  for (int i = s.length - 1; i >= 0; i--) {
    if (count > 0 && count % 3 == 0) result.write('.');
    result.write(s[i]);
    count++;
  }
  return result.toString().split('').reversed.join('');
}

String nhan(String s, int width) {
  int padding = width - s.runes.length;
  return s + ' ' * (padding > 0 ? padding : 0);
}

void main() {
  print('====================================');
  print('   CHỌN BÀI TẬP BẠN MUỐN THỰC HIỆN');
  print('====================================');
  print('1. Bài tập quản lý sinh viên');
  print('2. Bài tập quản lý đơn bán hàng');
  print('------------------------------------');
  stdout.write('Nhập lựa chọn (1 hoặc 2): ');
  String luaChon = stdin.readLineSync() ?? '';
  print('');

  switch (luaChon) {
    case '1':
      baiTapQuanLySinhVien();
      break;
    case '2':
      baiTapQuanLyDonBanHang();
      break;
    default:
      print('Lựa chọn không hợp lệ. Vui lòng nhập 1 hoặc 2.');
  }
}

void baiTapQuanLySinhVien() {
  print('===== BÀI TẬP QUẢN LÝ SINH VIÊN =====');

  stdout.write('Nhập họ tên nhân viên  : ');
  String hoTen = stdin.readLineSync(encoding: utf8) ?? '';

  stdout.write('Nhập số giờ làm việc   : ');
  double soGioLam = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Nhập lương mỗi giờ (VNĐ): ');
  double luongMoiGio = double.parse(stdin.readLineSync() ?? '0');

  double tongLuong = soGioLam * luongMoiGio;

  if (soGioLam > 40) tongLuong += tongLuong * 0.20;

  double thue = 0;
  if (tongLuong > 10000000) {
    thue = tongLuong * 0.10;
  } else if (tongLuong >= 7000000) {
    thue = tongLuong * 0.05;
  }

  double luongThucLinh = tongLuong - thue;

  const int w = 24;
  print('\n===== KẾT QUẢ TÍNH LƯƠNG =====');
  print('${nhan("Họ tên", w)}: $hoTen');
  print('${nhan("Tổng lương (trước thuế)", w)}: ${formatSo(tongLuong)} VNĐ');
  print('${nhan("Thuế thu nhập", w)}: ${formatSo(thue)} VNĐ');
  print('${nhan("Lương thực lãnh", w)}: ${formatSo(luongThucLinh)} VNĐ');
}

void baiTapQuanLyDonBanHang() {
  print('===== BÀI TẬP QUẢN LÝ ĐƠN BÁN HÀNG =====');

  stdout.write('Nhập tên sản phẩm  : ');
  String tenSanPham = stdin.readLineSync(encoding: utf8) ?? '';

  stdout.write('Nhập số lượng mua  : ');
  int soLuong = int.parse(stdin.readLineSync() ?? '0');

  stdout.write('Nhập đơn giá (VNĐ) : ');
  double donGia = double.parse(stdin.readLineSync() ?? '0');

  double thanhTien = soLuong * donGia;

  double phanTramGiam = 0;
  if (thanhTien >= 1000000) {
    phanTramGiam = 0.10;
  } else if (thanhTien >= 500000) {
    phanTramGiam = 0.05;
  }
  double soTienGiam = thanhTien * phanTramGiam;
  double sauGiamGia = thanhTien - soTienGiam;

  double thueVAT = sauGiamGia * 0.08;
  double tongThanhToan = sauGiamGia + thueVAT;

  String phan = (phanTramGiam * 100).toStringAsFixed(0);

  const int w = 18;
  print('\n========== HÓA ĐƠN BÁN HÀNG ==========');
  print('${nhan("Tên sản phẩm", w)}: $tenSanPham');
  print('${nhan("Số lượng", w)}: $soLuong');
  print('${nhan("Đơn giá", w)}: ${formatSo(donGia)} VNĐ');
  print('${nhan("Thành tiền", w)}: ${formatSo(thanhTien)} VNĐ');
  print('${nhan("Giảm giá ($phan%)", w)}: ${formatSo(soTienGiam)} VNĐ');
  print('${nhan("Thuế VAT (8%)", w)}: ${formatSo(thueVAT)} VNĐ');
  print('${nhan("Tổng thanh toán", w)}: ${formatSo(tongThanhToan)} VNĐ');
  print('========================================');
}
