import 'dart:io';
import 'dart:convert';
import 'helpers.dart';

// ===================== BÀI TẬP 3: QUẢN LÝ GIỎ HÀNG =====================

void menuBaiTap3() {
  List<Map<String, dynamic>> gioHang = [];

  while (true) {
    print('');
    print('==== QUẢN LÝ GIỎ HÀNG ====');
    print('1. Thêm sản phẩm vào giỏ hàng');
    print('2. Sửa sản phẩm trong giỏ hàng');
    print('3. Xóa sản phẩm khỏi giỏ hàng');
    print('4. Hiển thị giỏ hàng');
    print('5. Tính tổng tiền hóa đơn');
    print('6. Thoát chương trình');
    print('--------------------------');
    stdout.write('Nhập lựa chọn: ');
    String luaChon = stdin.readLineSync() ?? '';
    print('');

    switch (luaChon) {
      case '1':
        themSanPham(gioHang);
        break;
      case '2':
        suaSanPham(gioHang);
        break;
      case '3':
        xoaSanPham(gioHang);
        break;
      case '4':
        hienThiGioHang(gioHang);
        break;
      case '5':
        tinhTongTien(gioHang);
        break;
      case '6':
        print('Thoát chương trình.');
        return;
      default:
        print('Lựa chọn không hợp lệ!');
    }
  }
}

void themSanPham(List<Map<String, dynamic>> gioHang) {
  stdout.write('Nhập tên sản phẩm : ');
  String ten = stdin.readLineSync(encoding: utf8) ?? '';

  int soLuong  = nhapInt('Nhập số lượng     : ');
  double giaTien = nhapDouble('Nhập giá tiền (VNĐ): ');

  gioHang.add({'ten': ten, 'soLuong': soLuong, 'giaTien': giaTien});
  print('✔ Đã thêm "$ten" vào giỏ hàng!');
}

void suaSanPham(List<Map<String, dynamic>> gioHang) {
  if (gioHang.isEmpty) {
    print('Giỏ hàng trống!');
    return;
  }
  hienThiGioHang(gioHang);

  int stt = nhapInt('Nhập STT sản phẩm cần sửa: ');
  if (stt < 1 || stt > gioHang.length) {
    print('❌ STT không hợp lệ!');
    return;
  }

  Map<String, dynamic> sp = gioHang[stt - 1];
  print('Đang sửa: ${sp["ten"]} | SL: ${sp["soLuong"]} | Giá: ${formatSo(sp["giaTien"])} VNĐ');

  stdout.write('Tên mới (Enter để giữ nguyên): ');
  String tenMoi = stdin.readLineSync(encoding: utf8) ?? '';
  if (tenMoi.isNotEmpty) sp['ten'] = tenMoi;

  stdout.write('Số lượng mới (Enter để giữ nguyên): ');
  String slInput = stdin.readLineSync() ?? '';
  if (slInput.trim().isNotEmpty) {
    int? slMoi = int.tryParse(slInput.trim());
    if (slMoi != null) sp['soLuong'] = slMoi;
  }

  stdout.write('Giá mới (Enter để giữ nguyên): ');
  String giaInput = (stdin.readLineSync() ?? '').replaceAll(',', '.');
  if (giaInput.trim().isNotEmpty) {
    double? giaMoi = double.tryParse(giaInput.trim());
    if (giaMoi != null) sp['giaTien'] = giaMoi;
  }

  print('✔ Đã cập nhật sản phẩm thành công!');
}

void xoaSanPham(List<Map<String, dynamic>> gioHang) {
  if (gioHang.isEmpty) {
    print('Giỏ hàng trống!');
    return;
  }
  hienThiGioHang(gioHang);

  int stt = nhapInt('Nhập STT sản phẩm cần xóa: ');
  if (stt < 1 || stt > gioHang.length) {
    print('❌ STT không hợp lệ!');
    return;
  }

  String tenXoa = gioHang[stt - 1]['ten'];
  gioHang.removeAt(stt - 1);
  print('✔ Đã xóa "$tenXoa" khỏi giỏ hàng!');
}

void hienThiGioHang(List<Map<String, dynamic>> gioHang) {
  if (gioHang.isEmpty) {
    print('Giỏ hàng trống!');
    return;
  }
  print('========== GIỎ HÀNG ==========');
  print(
    '${nhan("STT", 5)}${nhan("Tên sản phẩm", 22)}${nhan("SL", 6)}${nhan("Đơn giá (VNĐ)", 16)}Thành tiền (VNĐ)',
  );
  print('-' * 65);
  for (int i = 0; i < gioHang.length; i++) {
    Map<String, dynamic> sp = gioHang[i];
    double thanhTien = sp['soLuong'] * sp['giaTien'];
    print(
      '${nhan("${i + 1}", 5)}${nhan(sp["ten"], 22)}${nhan("${sp["soLuong"]}", 6)}${nhan(formatSo(sp["giaTien"]), 16)}${formatSo(thanhTien)}',
    );
  }
  print('=' * 65);
}

void tinhTongTien(List<Map<String, dynamic>> gioHang) {
  if (gioHang.isEmpty) {
    print('Giỏ hàng trống!');
    return;
  }
  double tongTien = gioHang.fold(
    0,
    (sum, sp) => sum + sp['soLuong'] * sp['giaTien'],
  );
  print('========== HÓA ĐƠN ==========');
  for (var sp in gioHang) {
    double tt = sp['soLuong'] * sp['giaTien'];
    print('  ${sp["ten"]} x${sp["soLuong"]} = ${formatSo(tt)} VNĐ');
  }
  print('------------------------------');
  print('  TỔNG CỘNG: ${formatSo(tongTien)} VNĐ');
  print('==============================');
}
