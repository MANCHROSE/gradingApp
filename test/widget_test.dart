import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:my_gradeapp/screens/auth/login_screen.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Login screen shows EduTrack branding', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(),
        child: const MaterialApp(home: LoginScreen()),
      ),
    );

    expect(find.text('EduTrack'), findsOneWidget);
    expect(find.text('SIGN IN'), findsOneWidget);
  });
}
