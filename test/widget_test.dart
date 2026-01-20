import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:scube_app_task/screens/dashboard_first_page.dart';

void main() {
  group('Dashboard Layout Tests', () {
    testWidgets('Dashboard First Page should build without overflow', (WidgetTester tester) async {
      // Test First Page builds without overflow errors
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DashboardFirstPage(),
          ),
        ),
      );
      
      // Wait for the page to render
      await tester.pumpAndSettle();
      
      // Verify the page builds successfully
      expect(find.byType(DashboardFirstPage), findsOneWidget);
      
      // Verify navigation button exists
      expect(find.text('2nd Page Navigate'), findsOneWidget);
      
      // Verify no overflow errors (we're not testing navigation, just layout)
      expect(tester.takeException(), isNull);
    });
  });
}