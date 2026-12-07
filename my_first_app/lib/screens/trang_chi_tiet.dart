
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/todo_model.dart';

class TrangChiTiet extends StatelessWidget {
  final int index;

  const TrangChiTiet({super.key, required this.index});

  // Hiển thị hộp thoại sửa tên công việc
  void _suaCongViec(BuildContext context, String tieuDeCu) {
    final controller = TextEditingController(text: tieuDeCu);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sửa công việc'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Tên công việc mới',
              border: OutlineInputBorder(),
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  context.read<TodoModel>().suaTieuDe(
                    index,
                    controller.text,
                  );
                }

                Navigator.pop(dialogContext);
              },
              child: const Text('Lưu'),
            ),
          ],
        );
      },
    ).then((_) => controller.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final todo = context.watch<TodoModel>();

    if (index >= todo.danhSach.length) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chi tiết công việc')),
        body: const Center(
          child: Text('Công việc không còn tồn tại!'),
        ),
      );
    }

    final congViec = todo.danhSach[index];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết công việc'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tên công việc:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              congViec.tieuDe,
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 24),

            const Text(
              'Trạng thái:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              congViec.hoanThanh
                  ? 'Đã hoàn thành'
                  : 'Chưa hoàn thành',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                context.read<TodoModel>().toggle(index);
              },
              child: const Text('Thay đổi trạng thái'),
            ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () {
                _suaCongViec(context, congViec.tieuDe);
              },
              icon: const Icon(Icons.edit),
              label: const Text('Sửa tên công việc'),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Quay lại'),
            ),
          ],
        ),
      ),
    );
  }
}
