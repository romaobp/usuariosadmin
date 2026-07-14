import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://pvjlpzszzgawatmpklko.supabase.co';
  static const String anonKey =
      'sb_publishable_0rgAW1XzIv8zVd20YdA6uw_610rEGx-';

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: anonKey,
    );
  }
}
