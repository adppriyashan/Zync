import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:zync/src/features/auth/domain/entities/user_account.dart';
import 'package:zync/src/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final supabase.SupabaseClient _client;

  AuthRepositoryImpl(this._client);

  @override
  Future<UserAccount?> login(String email, String password) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    return _mapUser(response.user);
  }

  @override
  Future<UserAccount?> register(String email, String password, String fullName) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName},
    );
    return _mapUser(response.user);
  }

  @override
  Future<void> logout() => _client.auth.signOut();

  @override
  Stream<UserAccount?> authStateChanges() {
    return _client.auth.onAuthStateChange.map((event) => _mapUser(event.session?.user));
  }

  UserAccount? _mapUser(supabase.User? user) {
    if (user == null) return null;
    return UserAccount(
      id: user.id,
      email: user.email ?? '',
      fullName: user.userMetadata?['full_name'],
      createdAt: DateTime.tryParse(user.createdAt),
    );
  }
}
