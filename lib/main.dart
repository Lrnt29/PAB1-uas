
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'screen/login_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const DisCaferyApp());
}

class DisCaferyApp extends StatelessWidget {
  const DisCaferyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'DisCafery',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: LoginScreen(),
      ),
    );
  }
}
