
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'models/todo_model.dart';
import 'models/theme_model.dart';
import 'screens/trang_danh_sach.dart';
import 'screens/trang_chi_tiet.dart';

class Lab8App extends StatelessWidget {
  const Lab8App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => TodoModel(),
        ),
        ChangeNotifierProvider(
          create: (context) => ThemeModel(),
        ),
      ],
      child: const AppNoiDung(),
    );
  }
}

class AppNoiDung extends StatelessWidget {
  const AppNoiDung({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 8',

      themeMode: themeModel.themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),

      home: const TrangDanhSach(),

      // Khai báo Named Routes
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final index = settings.arguments as int;

          return MaterialPageRoute(
            builder: (context) {
              return TrangChiTiet(index: index);
            },
          );
        }

        return null;
      },
    );
  }
}
