
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConnection {
  static const String supabaseUrl = 'DAN_PROJECT_URL_VAO_DAY';
  static const String supabaseKey = 'DAN_PUBLISHABLE_KEY_VAO_DAY';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      publishableKey: supabaseKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> testConnection() async {
    try {
      await client.from('product1').select().limit(1);
      debugPrint('KET NOI SUPABASE THANH CONG!');
    } catch (e) {
      debugPrint('LOI KET NOI SUPABASE: $e');
    }
  }
}
