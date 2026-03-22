import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/auth_supabase_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/data/repositories/auth_supabase_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/sign_in_with_google.dart';
import '../../features/auth/domain/usecases/sign_out.dart';
import '../../features/auth/domain/usecases/get_current_user.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/settings/presentation/bloc/theme_bloc.dart';

final getIt = GetIt.instance;

/// Backend options
enum Backend { firebase, supabase }

/// Configure dependencies.
/// Change [backend] to switch between Firebase and Supabase.
void configureDependencies({Backend backend = Backend.supabase}) {
  switch (backend) {
    case Backend.firebase:
      _registerFirebase();
      break;
    case Backend.supabase:
      _registerSupabase();
      break;
  }

  // Use cases (backend-agnostic)
  getIt.registerLazySingleton(() => SignInWithGoogle(getIt()));
  getIt.registerLazySingleton(() => SignOut(getIt()));
  getIt.registerLazySingleton(() => GetCurrentUser(getIt()));

  // BLoCs
  getIt.registerFactory(() => AuthBloc(
        signInWithGoogle: getIt(),
        signOut: getIt(),
        getCurrentUser: getIt(),
      ));
  getIt.registerFactory(() => ThemeBloc());
}

void _registerFirebase() {
  getIt.registerLazySingleton(() => FirebaseAuth.instance);
  getIt.registerLazySingleton(() => FirebaseFirestore.instance);
  getIt.registerLazySingleton(() => GoogleSignIn());

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: getIt(),
      googleSignIn: getIt(),
      firestore: getIt(),
    ),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );
}

void _registerSupabase() {
  getIt.registerLazySingleton<SupabaseClient>(
    () => Supabase.instance.client,
  );

  getIt.registerLazySingleton<AuthSupabaseDataSource>(
    () => AuthSupabaseDataSourceImpl(supabase: getIt()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthSupabaseRepositoryImpl(remoteDataSource: getIt()),
  );
}
