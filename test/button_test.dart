import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notely/widgets/button.dart';

void main() {
  testWidgets('Button accepts taps', (WidgetTester tester) async {
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Button(
            text: 'Test',
            ontap: () {
              tapped = true;
            },
          ),
        ),
      ),
    );

    // Verify text exists
    expect(find.text('Test'), findsOneWidget);

    // Tap the button
    await tester.tap(find.byType(Button));
    await tester.pump();

    // Verify tap callback was called
    expect(tapped, isTrue);
  });
}
