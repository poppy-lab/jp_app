import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:jp_app/features/Snack/screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));

    // Test: Find Text + Button
    expect(find.text('Feeling Snackish Today?'), findsOneWidget);
    expect(find.text('Order Now'), findsOneWidget);
    expect(find.byType(Image), findsWidgets); // Cupcake + ggf. Hintergrund
  });
}
