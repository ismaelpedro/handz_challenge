import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handz_ds/handz_ds.dart';

void main() {
  group('DSButton Tests', () {
    testWidgets('Renders label and icon correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: const Scaffold(
            body: DSButton(
              label: 'Click Me',
              icon: Icons.add,
            ),
          ),
        ),
      );

      expect(find.text('CLICK ME'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('Triggers onPressed callback', (WidgetTester tester) async {
      bool pressed = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: Scaffold(
            body: DSButton(
              label: 'Button',
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(DSButton));
      expect(pressed, isTrue);
    });

    testWidgets('Disabled state prevents interaction', (WidgetTester tester) async {
      bool pressed = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: Scaffold(
            body: DSButton(
              label: 'Button',
              isDisabled: true,
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(DSButton));
      expect(pressed, isFalse);
    });

    testWidgets('Loading state shows progress indicator', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: const Scaffold(
            body: DSButton(
              label: 'Button',
              isLoading: true,
            ),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  group('DSTextField Tests', () {
    testWidgets('Displays label and hint text', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: Scaffold(
            body: DSTextField(
              label: 'User',
              hintText: 'Enter user',
            ),
          ),
        ),
      );

      expect(find.text('User'), findsOneWidget);
      expect(find.text('Enter user'), findsOneWidget);
    });

    testWidgets('Displays validation error text', (WidgetTester tester) async {
      final GlobalKey<FormState> formKey = GlobalKey<FormState>();
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: Scaffold(
            body: Form(
              key: formKey,
              child: DSTextField(
                label: 'Email',
                validator: (val) => val == null || val.isEmpty ? 'Error' : null,
              ),
            ),
          ),
        ),
      );

      formKey.currentState!.validate();
      await tester.pump();

      expect(find.text('Error'), findsOneWidget);
    });

    testWidgets('Password visibility toggle works', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: Scaffold(
            body: DSTextField(
              label: 'Password',
              isObscure: true,
            ),
          ),
        ),
      );

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.obscureText, isTrue);

      await tester.tap(find.byType(IconButton));
      await tester.pump();

      final textFieldAfter = tester.widget<TextField>(find.byType(TextField));
      expect(textFieldAfter.obscureText, isFalse);
    });
  });

  group('DSText Tests', () {
    testWidgets('Renders different variants', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: const Scaffold(
            body: Column(
              children: [
                DSText.headline1('H1'),
                DSText.body1('B1'),
              ],
            ),
          ),
        ),
      );

      expect(find.text('H1'), findsOneWidget);
      expect(find.text('B1'), findsOneWidget);
    });
  });

  group('DSCard Tests', () {
    testWidgets('Renders child content', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DSThemeFactory.create(extension: brandATheme),
          home: const Scaffold(
            body: DSCard(
              child: Text('Card Content'),
            ),
          ),
        ),
      );

      expect(find.text('Card Content'), findsOneWidget);
    });
  });

  group('DSSpacingBox Tests', () {
    testWidgets('Renders correct dimensions', (WidgetTester tester) async {
      await tester.pumpWidget(
        const DSSpacingBox.primary(),
      );

      final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
      expect(sizedBox.height, equals(16.0));
      expect(sizedBox.width, equals(16.0));
    });
  });
}
