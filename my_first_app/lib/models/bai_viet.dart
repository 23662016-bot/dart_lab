
class BaiViet {
  final int id;
  final String tieuDe;
  final String noiDung;

  BaiViet({
    required this.id,
    required this.tieuDe,
    required this.noiDung,
  });

  // Chuyển dữ liệu JSON thành đối tượng BaiViet
  factory BaiViet.fromJson(Map<String, dynamic> json) {
    return BaiViet(
      id: json['id'] as int,
      tieuDe: json['title'] as String,
      noiDung: json['body'] as String,
    );
  }
}
