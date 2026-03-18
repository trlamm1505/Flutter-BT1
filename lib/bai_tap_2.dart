import 'dart:io';
import 'dart:convert';
import 'helpers.dart';

// ===================== BÀI TẬP 2 =====================

void menuBaiTap2() {
  print('====================================');
  print('            BÀI TẬP 2');
  print('====================================');
  print('1. Quản lý sinh viên');
  print('2. Quản lý sản phẩm');
  print('------------------------------------');
  stdout.write('Nhập lựa chọn (1 hoặc 2): ');
  String luaChon = stdin.readLineSync() ?? '';
  print('');

  switch (luaChon) {
    case '1':
      baiTap2QuanLySinhVien();
      break;
    case '2':
      baiTap2QuanLySanPham();
      break;
    default:
      print('Lựa chọn không hợp lệ. Vui lòng nhập 1 hoặc 2.');
  }
}

// ---- 2.1: QUẢN LÝ SINH VIÊN ----

class SinhVien {
  String hoTen;
  double diemToan;
  double diemLy;
  double diemHoa;

  SinhVien(this.hoTen, this.diemToan, this.diemLy, this.diemHoa);

  double get dtb => (diemToan + diemLy + diemHoa) / 3;

  String get xepLoai {
    if (dtb >= 9) return 'Xuất sắc';
    if (dtb >= 7) return 'Giỏi';
    if (dtb >= 5) return 'Khá';
    return 'Kém';
  }
}

void baiTap2QuanLySinhVien() {
  List<SinhVien> danhSach = [];

  while (true) {
    print('');
    print('==== QUẢN LÝ SINH VIÊN ====');
    print('1. Thêm sinh viên');
    print('2. Hiển thị danh sách');
    print('3. Tìm sinh viên có ĐTB cao nhất');
    print('4. Thoát chương trình');
    print('--------------------------');
    stdout.write('Nhập lựa chọn: ');
    String luaChon = stdin.readLineSync() ?? '';
    print('');

    switch (luaChon) {
      case '1':
        _themSinhVien(danhSach);
        break;
      case '2':
        _hienThiDanhSachSV(danhSach);
        break;
      case '3':
        _timSVDTBCaoNhat(danhSach);
        break;
      case '4':
        print('Thoát chương trình.');
        return;
      default:
        print('Lựa chọn không hợp lệ!');
    }
  }
}

void _themSinhVien(List<SinhVien> ds) {
  stdout.write('Nhập họ tên sinh viên: ');
  String hoTen = stdin.readLineSync(encoding: utf8) ?? '';

  double dToan = nhapDouble('Nhập điểm Toán       : ');
  double dLy   = nhapDouble('Nhập điểm Lý         : ');
  double dHoa  = nhapDouble('Nhập điểm Hóa        : ');

  ds.add(SinhVien(hoTen, dToan, dLy, dHoa));
  print('✔ Đã thêm sinh viên "$hoTen" thành công!');
}

void _hienThiDanhSachSV(List<SinhVien> ds) {
  if (ds.isEmpty) {
    print('Danh sách sinh viên trống!');
    return;
  }
  print('========== DANH SÁCH SINH VIÊN ==========');
  print(
    '${nhan("STT", 5)}${nhan("Họ tên", 20)}${nhan("Toán", 7)}${nhan("Lý", 7)}${nhan("Hóa", 7)}${nhan("ĐTB", 8)}Xếp loại',
  );
  print('-' * 62);
  for (int i = 0; i < ds.length; i++) {
    SinhVien sv = ds[i];
    print(
      '${nhan("${i + 1}", 5)}${nhan(sv.hoTen, 20)}${nhan(sv.diemToan.toStringAsFixed(1), 7)}${nhan(sv.diemLy.toStringAsFixed(1), 7)}${nhan(sv.diemHoa.toStringAsFixed(1), 7)}${nhan(sv.dtb.toStringAsFixed(2), 8)}${sv.xepLoai}',
    );
  }
  print('==========================================');
}

void _timSVDTBCaoNhat(List<SinhVien> ds) {
  if (ds.isEmpty) {
    print('Danh sách sinh viên trống!');
    return;
  }
  SinhVien cao = ds.reduce((a, b) => a.dtb >= b.dtb ? a : b);
  print('==== SINH VIÊN CÓ ĐTB CAO NHẤT ====');
  print('Họ tên   : ${cao.hoTen}');
  print('ĐTB      : ${cao.dtb.toStringAsFixed(2)}');
  print('Xếp loại : ${cao.xepLoai}');
  print('=====================================');
}

// ---- 2.2: QUẢN LÝ SẢN PHẨM ----

class SanPham {
  String ten;
  double gia;
  int soLuong;

  SanPham(this.ten, this.gia, this.soLuong);
}

void baiTap2QuanLySanPham() {
  List<SanPham> kho = [];

  while (true) {
    print('');
    print('==== QUẢN LÝ SẢN PHẨM ====');
    print('1. Thêm sản phẩm');
    print('2. Hiển thị danh sách sản phẩm');
    print('3. Tìm kiếm sản phẩm theo tên');
    print('4. Bán sản phẩm');
    print('5. Thoát chương trình');
    print('--------------------------');
    stdout.write('Nhập lựa chọn: ');
    String luaChon = stdin.readLineSync() ?? '';
    print('');

    switch (luaChon) {
      case '1':
        _themSanPham(kho);
        break;
      case '2':
        _hienThiDanhSachSP(kho);
        break;
      case '3':
        _timKiemSanPham(kho);
        break;
      case '4':
        _banSanPham(kho);
        break;
      case '5':
        print('Thoát chương trình.');
        return;
      default:
        print('Lựa chọn không hợp lệ!');
    }
  }
}

void _themSanPham(List<SanPham> kho) {
  stdout.write('Nhập tên sản phẩm       : ');
  String ten = stdin.readLineSync(encoding: utf8) ?? '';

  double gia     = nhapDouble('Nhập giá tiền (VNĐ)     : ');
  int soLuong    = nhapInt('Nhập số lượng trong kho : ');

  kho.add(SanPham(ten, gia, soLuong));
  print('✔ Đã thêm sản phẩm "$ten" thành công!');
}

void _hienThiDanhSachSP(List<SanPham> kho) {
  if (kho.isEmpty) {
    print('Kho hàng trống!');
    return;
  }
  print('========== DANH SÁCH SẢN PHẨM ==========');
  print(
    '${nhan("STT", 5)}${nhan("Tên sản phẩm", 22)}${nhan("Giá (VNĐ)", 15)}Số lượng',
  );
  print('-' * 50);
  for (int i = 0; i < kho.length; i++) {
    SanPham sp = kho[i];
    print(
      '${nhan("${i + 1}", 5)}${nhan(sp.ten, 22)}${nhan(formatSo(sp.gia), 15)}${sp.soLuong}',
    );
  }
  print('=========================================');
}

void _timKiemSanPham(List<SanPham> kho) {
  stdout.write('Nhập tên sản phẩm cần tìm: ');
  String tuKhoa = (stdin.readLineSync(encoding: utf8) ?? '').toLowerCase();

  List<SanPham> ketQua =
      kho.where((sp) => sp.ten.toLowerCase().contains(tuKhoa)).toList();

  if (ketQua.isEmpty) {
    print('Không tìm thấy sản phẩm nào phù hợp!');
  } else {
    print('==== KẾT QUẢ TÌM KIẾM ====');
    for (SanPham sp in ketQua) {
      print('- ${sp.ten} | Giá: ${formatSo(sp.gia)} VNĐ | Tồn kho: ${sp.soLuong}');
    }
  }
}

void _banSanPham(List<SanPham> kho) {
  stdout.write('Nhập tên sản phẩm cần bán: ');
  String tenBan = (stdin.readLineSync(encoding: utf8) ?? '').toLowerCase();

  SanPham? sp;
  try {
    sp = kho.firstWhere((s) => s.ten.toLowerCase() == tenBan);
  } catch (_) {
    print('❌ Không tìm thấy sản phẩm "$tenBan" trong kho!');
    return;
  }

  int soLuongBan = nhapInt('Nhập số lượng cần bán    : ');

  if (soLuongBan > sp.soLuong) {
    print('❌ Lỗi: Số lượng tồn kho không đủ! (Còn ${sp.soLuong} sản phẩm)');
  } else {
    sp.soLuong -= soLuongBan;
    double thanhTien = soLuongBan * sp.gia;
    print('✔ Bán thành công!');
    print('  Sản phẩm       : ${sp.ten}');
    print('  Số lượng       : $soLuongBan');
    print('  Thành tiền     : ${formatSo(thanhTien)} VNĐ');
    print('  Tồn kho còn lại: ${sp.soLuong}');
  }
}
