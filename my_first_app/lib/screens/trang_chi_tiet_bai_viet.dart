import 'package:material_ui/material_ui.dart';
import '../models/bai_viet.dart';

class TrangChiTietBaiViet extends StatelessWidget {
  final BaiViet baiViet;

  const TrangChiTietBaiViet({
    super.key,
    required this.baiViet,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết bài viết'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bài viết số ${baiViet.id}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                baiViet.tieuDe,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                baiViet.noiDung,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}