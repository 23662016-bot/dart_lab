
enum LoaiGiaoDich {
  thu,
  chi,
}

class GiaoDich {
  final String id;
  final String ten;
  final double soTien;
  final LoaiGiaoDich loai;
  final DateTime ngay;
  final String ghiChu;

  GiaoDich({
    required this.id,
    required this.ten,
    required this.soTien,
    required this.loai,
    required this.ngay,
    this.ghiChu = '',
  });
}
