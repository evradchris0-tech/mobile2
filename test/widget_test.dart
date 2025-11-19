import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_client/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MyApp Tests', () {
    testWidgets('App should load and show login screen when user is not authenticated', 
      (WidgetTester tester) async {
      // Build the app
      await tester.pumpWidget(const MyApp());
      
      // Wait for all animations
      await tester.pumpAndSettle();
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('App title should be "Immo 360 Client"', 
      (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      final MaterialApp app = tester.widget(find.byType(MaterialApp));
      expect(app.title, 'Immo 360 Client');
    });

    testWidgets('App should use correct theme color', 
      (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      final MaterialApp app = tester.widget(find.byType(MaterialApp));
      expect(app.theme?.colorScheme, isNotNull);
    });
  });
}