import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_boilerplate/core/constants/app_constants.dart';

void main() {
  group('AppConstants', () {
    test('appName should be Flutter Boilerplate', () {
      expect(AppConstants.appName, 'Flutter Boilerplate');
    });

    test('usersCollection should be users', () {
      expect(AppConstants.usersCollection, 'users');
    });

    test('themeKey should be theme_mode', () {
      expect(AppConstants.themeKey, 'theme_mode');
    });

    test('localeKey should be locale', () {
      expect(AppConstants.localeKey, 'locale');
    });
  });
}
