
import 'package:material_ui/material_ui.dart';
import 'trang_bai_viet.dart';
import 'trang_nguoi_dung.dart';

class TrangChuLab9 extends StatefulWidget {
  const TrangChuLab9({super.key});

  @override
  State<TrangChuLab9> createState() => _TrangChuLab9State();
}

class _TrangChuLab9State extends State<TrangChuLab9> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    TrangBaiViet(),
    TrangNguoiDung(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.article_outlined),
            selectedIcon: Icon(Icons.article),
            label: 'Bài viết',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Người dùng',
          ),
        ],
      ),
    );
  }
}
