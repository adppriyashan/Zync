import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_account.freezed.dart';
part 'user_account.g.dart';

@freezed
class UserAccount with _$UserAccount {
  const factory UserAccount({
    required String id,
    required String email,
    String? fullName,
    String? tuyaUid,
    DateTime? createdAt,
  }) = _UserAccount;

  factory UserAccount.fromJson(Map<String, dynamic> json) => _$UserAccountFromJson(json);
}
