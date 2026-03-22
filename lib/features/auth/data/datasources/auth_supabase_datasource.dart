import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../../domain/entities/user_entity.dart';

abstract class AuthSupabaseDataSource {
  Future<UserModel?> signInWithGoogle();
  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
  Stream<UserEntity?> get authStateChanges;
}

class AuthSupabaseDataSourceImpl implements AuthSupabaseDataSource {
  final SupabaseClient supabase;

  AuthSupabaseDataSourceImpl({required this.supabase});

  @override
  Future<UserModel?> signInWithGoogle() async {
    final response = await supabase.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'io.supabase.flutterboilerplate://login-callback/',
    );

    // OAuth redirects — after redirect, check current user
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    final userModel = UserModel(
      uid: user.id,
      email: user.email ?? '',
      displayName: user.userMetadata?['full_name'],
      photoUrl: user.userMetadata?['avatar_url'],
      createdAt: DateTime.tryParse(user.createdAt ?? '') ?? DateTime.now(),
    );

    // Upsert user profile in Supabase
    await supabase.from('users').upsert({
      'id': user.id,
      'email': userModel.email,
      'display_name': userModel.displayName,
      'photo_url': userModel.photoUrl,
      'created_at': userModel.createdAt.toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    });

    return userModel;
  }

  @override
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    return UserModel(
      uid: user.id,
      email: user.email ?? '',
      displayName: user.userMetadata?['full_name'],
      photoUrl: user.userMetadata?['avatar_url'],
      createdAt: DateTime.tryParse(user.createdAt ?? '') ?? DateTime.now(),
    );
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return supabase.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      if (user == null) return null;
      return UserModel(
        uid: user.id,
        email: user.email ?? '',
        displayName: user.userMetadata?['full_name'],
        photoUrl: user.userMetadata?['avatar_url'],
        createdAt: DateTime.tryParse(user.createdAt ?? '') ?? DateTime.now(),
      );
    });
  }
}
