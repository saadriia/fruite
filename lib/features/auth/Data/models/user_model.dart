import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:fruithub/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.email, required super.uId, required super.name});

  factory UserModel.fromSupabaseUser(supabase.User user) {
    return UserModel(
      email: user.email ?? '',
      uId: user.id,
      name: user.userMetadata?['full_name'] ?? user.userMetadata?['name'] ?? '',
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      email: map['email'] ?? '',
      uId: map['uId'] ?? '',
      name: map['name'] ?? '',
    );
  }
}
