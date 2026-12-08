
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'models/chi_tieu_model.dart';
import 'screens/man_hinh_chinh.dart';

class Lab10App extends StatelessWidget {
  const Lab10App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ChiTieuModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Quản lý chi tiêu',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          useMaterial3: true,
        ),
        home: const ManHinhChinh(),
      ),
    );
  }
}
