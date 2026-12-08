
import 'package:material_ui/material_ui.dart';
import 'lab10/lab10_app.dart';
import 'supabase_connection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SupabaseConnection.initialize();
  await SupabaseConnection.testConnection();

  runApp(const Lab10App());
}
