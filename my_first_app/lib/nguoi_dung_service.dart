
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/nguoi_dung.dart';

Future<List<NguoiDung>> taiDanhSachNguoiDung() async {
  final response = await http
      .get(
        Uri.parse('https://jsonplaceholder.typicode.com/users'),
      )
      .timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          throw Exception('Quá thời gian chờ! Vui lòng thử lại.');
        },
      );

  if (response.statusCode != 200) {
    throw Exception(
      'Lỗi tải dữ liệu: mã HTTP ${response.statusCode}',
    );
  }

  final List<dynamic> duLieuJson = jsonDecode(response.body);

  return duLieuJson
      .map((item) => NguoiDung.fromJson(item))
      .toList();
}
