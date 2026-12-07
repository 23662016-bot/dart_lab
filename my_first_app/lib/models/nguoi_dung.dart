
class NguoiDung {
  final int id;
  final String ten;
  final String email;

  NguoiDung({
    required this.id,
    required this.ten,
    required this.email,
  });

  factory NguoiDung.fromJson(Map<String, dynamic> json) {
    return NguoiDung(
      id: json['id'] as int,
      ten: json['name'] as String,
      email: json['email'] as String,
    );
  }
}
