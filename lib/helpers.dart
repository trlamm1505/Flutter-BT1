import 'dart:io';
import 'dart:convert';

// ===================== HELPERS =====================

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

double nhapDouble(String label) {
  while (true) {
    stdout.write(label);
    String input = (stdin.readLineSync() ?? '').replaceAll(',', '.');
    double? value = double.tryParse(input);
    if (value != null) return value;
    print('  ⚠ Giá trị không hợp lệ, vui lòng nhập lại!');
  }
}

int nhapInt(String label) {
  while (true) {
    stdout.write(label);
    String input = stdin.readLineSync() ?? '';
    int? value = int.tryParse(input.trim());
    if (value != null) return value;
    print('  ⚠ Giá trị không hợp lệ, vui lòng nhập lại!');
  }
}
