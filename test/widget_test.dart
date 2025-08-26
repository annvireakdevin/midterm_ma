import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// If your main.dart is at lib/main.dart, use this:
import 'package:midterm_ma/main.dart';
// If (instead) you kept it in lib/screens/main.dart, use:
// import 'package:midterm_ma/screens/main.dart';

void main() {
  testWidgets('Login loads and navigates to Register', (WidgetTester tester) async {
    // Boot the real app
    await tester.pumpWidget(const MidtermApp());

    // Login screen (photo1 style) is visible
    expect(find.text('Login here'), findsOneWidget);
    expect(find.text('Create new account'), findsOneWidget);

    // Tap "Create new account" -> Register screen (photo2 style)
    await tester.tap(find.text('Create new account'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsOneWidget);

    // Try submit empty -> see validation messages
    await tester.tap(find.text('Sign up'));
    await tester.pump(); // let error texts render

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
  });
}
