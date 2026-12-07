
import 'package:material_ui/material_ui.dart';
import 'cong_viec.dart';

class TrangTodo extends StatefulWidget {
  const TrangTodo({super.key});

  @override
  State<TrangTodo> createState() => _TrangTodoState();
}

class _TrangTodoState extends State<TrangTodo> {
  final List<CongViec> _dsCongViec = [
    CongViec('Hoc Dart co ban'),
    CongViec('Hoc Flutter widget'),
  ];

  final TextEditingController _controller = TextEditingController();

  // Them cong viec
  void _themCongViec() {
    final String noiDung = _controller.text.trim();

    if (noiDung.isEmpty) return;

    setState(() {
      _dsCongViec.add(CongViec(noiDung));
      _controller.clear();
    });
  }

  // Danh dau hoan thanh
  void _toggleHoanThanh(int index, bool value) {
    setState(() {
      _dsCongViec[index].hoanThanh = value;
    });
  }

  // Xoa mot cong viec
  void _xoaCongViec(CongViec cv) {
    setState(() {
      _dsCongViec.remove(cv);
    });
  }

  // Xoa tat ca cong viec da hoan thanh
  void _xoaCongViecHoanThanh() {
    setState(() {
      _dsCongViec.removeWhere((cv) => cv.hoanThanh);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Dem so cong viec chua hoan thanh
    final int conLai =
        _dsCongViec.where((cv) => !cv.hoanThanh).length;

    final int tong = _dsCongViec.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sach cong viec'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            // Khu vuc nhap cong viec
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Nhap cong viec...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _themCongViec(),
                  ),
                ),

                const SizedBox(width: 8),

                ElevatedButton(
                  onPressed: _themCongViec,
                  child: const Text('Them'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Hien thi so cong viec con lai
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Con lai: $conLai / $tong cong viec',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Nut xoa cong viec da hoan thanh
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _dsCongViec.any((cv) => cv.hoanThanh)
                    ? _xoaCongViecHoanThanh
                    : null,
                icon: const Icon(Icons.delete),
                label: const Text(
                  'Xoa tat ca cong viec da hoan thanh',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Danh sach cong viec
            Expanded(
              child: _dsCongViec.isEmpty
                  ? const Center(
                      child: Text('Chua co cong viec nao!'),
                    )
                  : ListView.builder(
                      itemCount: _dsCongViec.length,

                      itemBuilder: (context, index) {
                        final cv = _dsCongViec[index];

                        return Dismissible(
                          key: ValueKey(cv),

                          direction: DismissDirection.horizontal,

                          // Nen khi vuot
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.only(left: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),

                          secondaryBackground: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),

                          // Xoa khi vuot
                          onDismissed: (direction) {
                            _xoaCongViec(cv);
                          },

                          child: Card(
                            child: ListTile(
                              leading: Checkbox(
                                value: cv.hoanThanh,
                                onChanged: (value) {
                                  _toggleHoanThanh(
                                    index,
                                    value ?? false,
                                  );
                                },
                              ),

                              title: Text(
                                cv.tieuDe,
                                style: TextStyle(
                                  decoration: cv.hoanThanh
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  color: cv.hoanThanh
                                      ? Colors.grey
                                      : Colors.black,
                                ),
                              ),

                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  _xoaCongViec(cv);
                                },
                              ),
                            ),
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
