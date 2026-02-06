import 'package:flutter_test/flutter_test.dart';
import 'package:handz_challenge/src/controllers/login_controller.dart';

void main() {
  late LoginController controller;

  setUp(() {
    controller = LoginController();
  });

  group('LoginController Unit Tests', () {
    test('Initial state should be correct', () {
      expect(controller.isLoading, isFalse);
      expect(controller.emailController.text, isEmpty);
      expect(controller.passwordController.text, isEmpty);
    });

    test('Email validation should work correctly', () {
      expect(controller.validateEmail(''), 'Email is required');
      expect(controller.validateEmail('invalid-email'), 'Invalid email address');
      expect(controller.validateEmail('test@test.com'), isNull);
    });

    test('Password validation should work correctly', () {
      expect(controller.validatePassword(''), 'Password is required');
      expect(controller.validatePassword('123'), 'Minimum 6 characters');
      expect(controller.validatePassword('123456'), isNull);
    });
  });
}
