import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:fruithub/core/errors/exeption.dart';

class SupabaseAuthServices {
  final supabase.SupabaseClient _client = supabase.Supabase.instance.client;

  supabase.User? get currentUser => _client.auth.currentUser;

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<supabase.User> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': name},
      );
      if (response.user == null) {
        throw CustomException(message: 'حدث خطأ في إنشاء الحساب');
      }
      return response.user!;
    } on supabase.AuthException catch (e) {
      if (e.message.contains('User already registered') || e.message.contains('already exists')) {
        throw CustomException(message: 'هذا البريد مسجل بالفعل');
      } else if (e.message.contains('Password should be')) {
        throw CustomException(message: 'كلمة المرور ضعيفة');
      } else {
        throw CustomException(message: e.message);
      }
    } catch (e) {
      throw CustomException(message: 'لقد حدث خطأ ما. الرجاء المحاولة مرة أخرى');
    }
  }

  Future<supabase.User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw CustomException(message: 'حدث خطأ في تسجيل الدخول');
      }
      return response.user!;
    } on supabase.AuthException catch (e) {
      if (e.message.contains('Invalid login credentials')) {
        throw CustomException(message: 'البريد أو كلمة المرور غير صحيحة');
      } else {
        throw CustomException(message: e.message);
      }
    } catch (e) {
      throw CustomException(message: 'لقد حدث خطأ ما. الرجاء المحاولة مرة أخرى');
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      await _client.auth.signInWithOAuth(
        supabase.OAuthProvider.google,
      );
    } catch (e) {
      throw CustomException(message: 'فشل تسجيل الدخول بواسطة Google');
    }
  }

  Future<void> signInWithFacebook() async {
    try {
      await _client.auth.signInWithOAuth(
        supabase.OAuthProvider.facebook,
      );
    } catch (e) {
      throw CustomException(message: 'فشل تسجيل الدخول بواسطة Facebook');
    }
  }

  Future<void> signInWithGithub() async {
    try {
      await _client.auth.signInWithOAuth(
        supabase.OAuthProvider.github,
      );
    } catch (e) {
      throw CustomException(message: 'فشل تسجيل الدخول بواسطة GitHub');
    }
  }
}
