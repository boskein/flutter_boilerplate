import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_boilerplate/features/auth/domain/entities/user_entity.dart';

void main() {
  group('UserEntity', () {
    test('should create a valid UserEntity', () {
      final user = UserEntity(
        uid: '123',
        email: 'test@example.com',
        displayName: 'Test User',
        photoUrl: 'https://example.com/photo.jpg',
        createdAt: DateTime(2026, 1, 1),
      );

      expect(user.uid, '123');
      expect(user.email, 'test@example.com');
      expect(user.displayName, 'Test User');
      expect(user.photoUrl, 'https://example.com/photo.jpg');
    });

    test('two entities with same props should be equal', () {
      final date = DateTime(2026, 1, 1);
      final user1 = UserEntity(uid: '123', email: 'a@b.com', createdAt: date);
      final user2 = UserEntity(uid: '123', email: 'a@b.com', createdAt: date);

      expect(user1, equals(user2));
    });

    test('entities with different uid should not be equal', () {
      final date = DateTime(2026, 1, 1);
      final user1 = UserEntity(uid: '123', email: 'a@b.com', createdAt: date);
      final user2 = UserEntity(uid: '456', email: 'a@b.com', createdAt: date);

      expect(user1, isNot(equals(user2)));
    });

    test('optional fields should be nullable', () {
      final user = UserEntity(
        uid: '123',
        email: 'test@example.com',
        createdAt: DateTime(2026, 1, 1),
      );

      expect(user.displayName, isNull);
      expect(user.photoUrl, isNull);
    });
  });
}
