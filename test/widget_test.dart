// Widget test placeholder for Module 8 assignment.
// No tests are required — only UI implementation.

import 'package:flutter_test/flutter_test.dart';
import 'package:contact_list/main.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const ContactApp());
    expect(find.text('Contact List'), findsOneWidget);
  });
}
