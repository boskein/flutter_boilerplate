import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserEntity?> signInWithGoogle() => remoteDataSource.signInWithGoogle();

  @override
  Future<void> signOut() => remoteDataSource.signOut();

  @override
  Future<UserEntity?> getCurrentUser() => remoteDataSource.getCurrentUser();

  @override
  Stream<UserEntity?> get authStateChanges => remoteDataSource.authStateChanges;
}
