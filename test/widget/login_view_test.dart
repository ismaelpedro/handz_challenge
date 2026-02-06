import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handz_challenge/src/views/login_view.dart';
import 'package:handz_ds/handz_ds.dart';

void main() {
  group('LoginView Widget Tests', () {
    testWidgets('Renders all login components correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: const LoginView(
            title: 'Welcome',
            subtitle: 'Sign in',
          ),
        ),
      );

      expect(find.text('Welcome'), findsOneWidget);
      expect(find.text('Sign in'), findsOneWidget);
      expect(find.text('SIGN IN'), findsOneWidget);
      expect(find.byType(DSTextField), findsNWidgets(2));
    });

    testWidgets('Validation errors appear on empty login attempt', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: const LoginView(
            title: 'Welcome',
            subtitle: 'Sign in',
          ),
        ),
      );

      await tester.tap(find.text('SIGN IN'));
      await tester.pump();

      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('Inputs update correctly and validation disappears', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: const LoginView(
            title: 'Welcome',
            subtitle: 'Sign in',
          ),
        ),
      );

      await tester.enterText(find.byType(TextField).first, 'test@test.com');
      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.pump();

      expect(find.text('test@test.com'), findsOneWidget);
      
      await tester.tap(find.text('SIGN IN'));
      await tester.pumpAndSettle();
      
      expect(find.text('Email is required'), findsNothing);
      expect(find.text('Password is required'), findsNothing);
    });
  });
}
