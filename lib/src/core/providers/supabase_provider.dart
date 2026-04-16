import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// These are injected at build time via --dart-define-from-file=env.json
// See env.json in the project root (never commit it).
const _supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const _supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

/// Global provider for the Supabase client.
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

/// Call this once in [main] before [runApp].
Future<void> initializeSupabase() async {
  assert(_supabaseUrl.isNotEmpty, 'SUPABASE_URL is not set. Run with --dart-define-from-file=env.json');
  assert(_supabaseAnonKey.isNotEmpty, 'SUPABASE_ANON_KEY is not set. Run with --dart-define-from-file=env.json');
  
  await Supabase.initialize(
    url: _supabaseUrl,
    anonKey: _supabaseAnonKey,
  );
}
