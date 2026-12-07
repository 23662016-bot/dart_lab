
import 'package:material_ui/material_ui.dart';
import 'trang_chi_tiet_bai_viet.dart';
import '../models/bai_viet.dart';
import '../bai_viet_service.dart';

class TrangBaiViet extends StatefulWidget {
  const TrangBaiViet({super.key});

  @override
  State<TrangBaiViet> createState() => _TrangBaiVietState();
}

class _TrangBaiVietState extends State<TrangBaiViet> {
  late Future<List<BaiViet>> _future;

  @override
  void initState() {
    super.initState();
    _future = taiDanhSachBaiViet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách bài viết'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại',
            onPressed: () {
              setState(() {
                _future = taiDanhSachBaiViet();
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<List<BaiViet>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Đã có lỗi: ${snapshot.error}'),
            );
          }

          final ds = snapshot.data ?? [];

          if (ds.isEmpty) {
            return const Center(
              child: Text('Không có bài viết nào!'),
            );
          }

          return ListView.builder(
            itemCount: ds.length,
            itemBuilder: (context, index) {
              final baiViet = ds[index];

              return ListTile(
                leading: CircleAvatar(
                  child: Text('${baiViet.id}'),
                ),
                title: Text(baiViet.tieuDe),
                subtitle: Text(
                  baiViet.noiDung,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TrangChiTietBaiViet(
                        baiViet: baiViet,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
