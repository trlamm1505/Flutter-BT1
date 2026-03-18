import 'dart:io';
import 'bai_tap_1.dart';
import 'bai_tap_2.dart';
import 'bai_tap_3.dart';

void main() {
  while (true) {
    print('');
    print('====================================');
    print('   CHỌN BÀI TẬP BẠN MUỐN THỰC HIỆN');
    print('====================================');
    print('1. Bài tập 1');
    print('2. Bài tập 2');
    print('3. Bài tập 3');
    print('------------------------------------');
    stdout.write('Nhập lựa chọn (1, 2 hoặc 3): ');
    String luaChon = stdin.readLineSync() ?? '';
    print('');

    switch (luaChon) {
      case '1':
        menuBaiTap1();
        break;
      case '2':
        menuBaiTap2();
        break;
      case '3':
        menuBaiTap3();
        break;
      default:
        print('Lựa chọn không hợp lệ. Vui lòng nhập 1, 2 hoặc 3.');
    }
  }
}
