
import 'package:material_ui/material_ui.dart';
import 'lab9.dart';

void main() {
  runApp(const Lab9App());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 9 - Users',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const TrangNguoiDung(),
    );
  }
}
