import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notely/widgets/button.dart';
import 'package:notely/widgets/custom_field.dart';

void main() {
  group('Button Widget', () {
    testWidgets('renders text and responds to tap', (WidgetTester tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Button(
              text: 'Click Me',
              ontap: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      expect(find.text('Click Me'), findsOneWidget);

      await tester.tap(find.byType(Button));
      await tester.pump();

      expect(tapped, isTrue);
    });
  });

  group('CustomField Widget', () {
    testWidgets('renders label and handles text input', (WidgetTester tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomField(
              controller: controller,
              labelText: 'Enter Text',
              onTap: null,
            ),
          ),
        ),
      );

      expect(find.text('Enter Text'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Hello World');
      expect(controller.text, 'Hello World');
    });

    testWidgets('toggles visibility icon when onTap is provided', (WidgetTester tester) async {
      final controller = TextEditingController();
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomField(
              controller: controller,
              labelText: 'Password',
              isSecure: true,
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.visibility), findsOneWidget);

      await tester.tap(find.byType(IconButton));
      await tester.pump();

      expect(tapped, isTrue);
    });

     testWidgets('shows visibility_off icon when isSecure is false', (WidgetTester tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomField(
              controller: controller,
              labelText: 'Password',
              isSecure: false,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.visibility_off), findsOneWidget);
    });
  });
}
