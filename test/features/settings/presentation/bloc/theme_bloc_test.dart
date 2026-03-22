import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_boilerplate/features/settings/presentation/bloc/theme_bloc.dart';

void main() {
  group('ThemeState', () {
    test('default theme mode should be system', () {
      const state = ThemeState();
      expect(state.themeMode, ThemeMode.system);
    });

    test('should support value equality', () {
      const state1 = ThemeState(themeMode: ThemeMode.dark);
      const state2 = ThemeState(themeMode: ThemeMode.dark);
      expect(state1, equals(state2));
    });

    test('different theme modes should not be equal', () {
      const state1 = ThemeState(themeMode: ThemeMode.dark);
      const state2 = ThemeState(themeMode: ThemeMode.light);
      expect(state1, isNot(equals(state2)));
    });
  });

  group('ThemeEvent', () {
    test('ThemeChanged should contain themeMode', () {
      final event = ThemeChanged(ThemeMode.dark);
      expect(event.themeMode, ThemeMode.dark);
      expect(event.props, [ThemeMode.dark]);
    });

    test('ThemeLoadRequested props should be empty', () {
      expect(ThemeLoadRequested().props, []);
    });
  });
}
