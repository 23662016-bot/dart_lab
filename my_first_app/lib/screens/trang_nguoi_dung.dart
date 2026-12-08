
import 'package:material_ui/material_ui.dart';
import '../models/nguoi_dung.dart';
import '../nguoi_dung_service.dart';

class TrangNguoiDung extends StatefulWidget {
  const TrangNguoiDung({super.key});

  @override
  State<TrangNguoiDung> createState() => _TrangNguoiDungState();
}

class _TrangNguoiDungState extends State<TrangNguoiDung> {
  late Future<List<NguoiDung>> _future;

  @override
  void initState() {
    super.initState();
    _future = taiDanhSachNguoiDung();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách người dùng'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại',
            onPressed: () {
              setState(() {
                _future = taiDanhSachNguoiDung();
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<List<NguoiDung>>(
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
              child: Text('Không có người dùng nào!'),
            );
          }

          return ListView.builder(
            itemCount: ds.length,
            itemBuilder: (context, index) {
              final nguoiDung = ds[index];

              return ListTile(
                leading: CircleAvatar(
                  child: Text('${nguoiDung.id}'),
                ),
                title: Text(nguoiDung.name),
                subtitle: Text(nguoiDung.email),
              );
            },
          );
        },
      ),
    );
  }
}
