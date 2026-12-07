
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/bai_viet.dart';

Future<List<BaiViet>> taiDanhSachBaiViet() async {
  final response = await http
      .get(
        Uri.parse(
          'https://jsonplaceholder.typicode.com/posts?_limit=15',
        ),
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
      .map((item) => BaiViet.fromJson(item))
      .toList();
}
