import 'package:zync/src/features/auth/domain/entities/user_account.dart';

abstract class AuthRepository {
  Future<UserAccount?> login(String email, String password);
  Future<UserAccount?> register(String email, String password, String fullName);
  Future<void> logout();
  Stream<UserAccount?> authStateChanges();
}
