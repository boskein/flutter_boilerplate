import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_boilerplate/features/auth/presentation/bloc/auth_bloc.dart';

void main() {
  group('AuthEvent', () {
    test('AuthCheckRequested props should be empty', () {
      expect(AuthCheckRequested().props, []);
    });

    test('AuthGoogleSignInRequested props should be empty', () {
      expect(AuthGoogleSignInRequested().props, []);
    });

    test('AuthSignOutRequested props should be empty', () {
      expect(AuthSignOutRequested().props, []);
    });
  });

  group('AuthState', () {
    test('AuthInitial props should be empty', () {
      expect(AuthInitial().props, []);
    });

    test('AuthLoading props should be empty', () {
      expect(AuthLoading().props, []);
    });

    test('AuthUnauthenticated props should be empty', () {
      expect(AuthUnauthenticated().props, []);
    });

    test('AuthError should contain message', () {
      final state = AuthError('Something went wrong');
      expect(state.message, 'Something went wrong');
      expect(state.props, ['Something went wrong']);
    });
  });
}
