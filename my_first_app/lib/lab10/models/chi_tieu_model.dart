
import 'package:material_ui/material_ui.dart';
import 'giao_dich.dart';

class ChiTieuModel extends ChangeNotifier {
  final List<GiaoDich> _giaoDich = [];

  List<GiaoDich> get giaoDich => [..._giaoDich];

  double get tongThu {
    return _giaoDich
        .where((gd) => gd.loai == LoaiGiaoDich.thu)
        .fold(0, (sum, gd) => sum + gd.soTien);
  }

  double get tongChi {
    return _giaoDich
        .where((gd) => gd.loai == LoaiGiaoDich.chi)
        .fold(0, (sum, gd) => sum + gd.soTien);
  }

  double get soDu => tongThu - tongChi;

  void themGiaoDich(GiaoDich gd) {
    _giaoDich.insert(0, gd);
    notifyListeners();
  }

  void xoaGiaoDich(String id) {
    _giaoDich.removeWhere((gd) => gd.id == id);
    notifyListeners();
  }
}
