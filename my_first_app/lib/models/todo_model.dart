
import 'package:material_ui/material_ui.dart';
import '../cong_viec.dart';

class TodoModel extends ChangeNotifier {
  final List<CongViec> _ds = [
    CongViec('Học Flutter'),
    CongViec('Hoàn thành Lab 7'),
    CongViec('Tìm hiểu Provider'),
  ];

  // Lấy danh sách công việc
  List<CongViec> get danhSach => List.unmodifiable(_ds);

  // Đếm số công việc chưa hoàn thành
  int get soConLai => _ds.where((cv) => !cv.hoanThanh).length;

  // Thêm công việc
  void them(String tieuDe) {
    if (tieuDe.trim().isEmpty) return;

    _ds.add(CongViec(tieuDe.trim()));
    notifyListeners();
  }

  // Đánh dấu hoàn thành hoặc chưa hoàn thành
  void toggle(int index) {
    if (index < 0 || index >= _ds.length) return;

    _ds[index].hoanThanh = !_ds[index].hoanThanh;
    notifyListeners();
  }

  // Xóa công việc
  void xoa(int index) {
    if (index < 0 || index >= _ds.length) return;

    _ds.removeAt(index);
    notifyListeners();
  }

  // Sửa tên công việc
  void suaTieuDe(int index, String tieuDeMoi) {
    if (index < 0 || index >= _ds.length) return;
    if (tieuDeMoi.trim().isEmpty) return;

    _ds[index].tieuDe = tieuDeMoi.trim();
    notifyListeners();
  }
}
