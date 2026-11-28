import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/Screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen builds and executes animation',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SplashScreen(),
      ),
    );

    // Verify SplashScreen is loaded
    expect(find.byType(SplashScreen), findsOneWidget);

    // Initial state: verify transition widgets and logo image exist
    expect(find.byType(FadeTransition), findsWidgets);
    expect(find.byType(ScaleTransition), findsWidgets);
    expect(find.byType(SlideTransition), findsWidgets);
    expect(find.byType(Image), findsOneWidget);

    // Advance through the entrance animation
    await tester.pump(const Duration(milliseconds: 600));

    // Advance to reveal and settling glow
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 300));
  });
}
