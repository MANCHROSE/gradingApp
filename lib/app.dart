import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_theme.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:my_gradeapp/screens/auth/login_screen.dart';
import 'package:provider/provider.dart';

class EduTrackApp extends StatelessWidget {
  const EduTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'EduTrack',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const LoginScreen(),
      ),
    );
  }
}
