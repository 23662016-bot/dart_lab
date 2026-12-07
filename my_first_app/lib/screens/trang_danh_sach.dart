
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/todo_model.dart';
import '../models/theme_model.dart';

class TrangDanhSach extends StatefulWidget {
  const TrangDanhSach({super.key});

  @override
  State<TrangDanhSach> createState() => _TrangDanhSachState();
}

class _TrangDanhSachState extends State<TrangDanhSach> {
  final TextEditingController _controller = TextEditingController();

  // Thêm công việc
  void _themCongViec() {
    context.read<TodoModel>().them(_controller.text);
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todo = context.watch<TodoModel>();
    final danhSach = todo.danhSach;
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 8 - Todo List'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(
              themeModel.isDark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            tooltip: 'Chuyển giao diện sáng/tối',
            onPressed: () {
              context.read<ThemeModel>().toggleTheme();
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Nhập công việc',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _themCongViec(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _themCongViec,
                  child: const Text('Thêm'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Text(
              'Còn lại: ${todo.soConLai} / ${danhSach.length} công việc',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                itemCount: danhSach.length,
                itemBuilder: (context, index) {
                  final congViec = danhSach[index];

                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: congViec.hoanThanh,
                        onChanged: (_) {
                          context.read<TodoModel>().toggle(index);
                        },
                      ),

                      title: Text(
                        congViec.tieuDe,
                        style: TextStyle(
                          decoration: congViec.hoanThanh
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),

                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          context.read<TodoModel>().xoa(index);
                        },
                      ),

                      // Điều hướng bằng Named Routes
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/detail',
                          arguments: index,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
