import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  // Replace with your actual Supabase project URL and anon key
  static const String url = 'https://wcvsskwnsaxeocjapfbt.supabase.co';
  static const String anonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndjdnNza3duc2F4ZW9jamFwZmJ0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzIxNzI0OTIsImV4cCI6MjA4Nzc0ODQ5Mn0.qIR99DtGKDtYS_7H7A19_PKMMlnxbthXKTfGbpwc1UU';

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(url: url, anonKey: anonKey);
  }
}
