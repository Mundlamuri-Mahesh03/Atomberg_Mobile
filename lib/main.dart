import 'package:atomberg_mobile/core/api/api_client.dart';
import 'package:atomberg_mobile/core/storage/secure_storage.dart';
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load token from secure storage
  final token = await SecureStorage.getToken('accessToken');
  if (token != null) {
    ApiClient.dio.options.headers['Authorization'] = 'Bearer $token';
  }

  runApp(const AtombergApp());
}

class AtombergApp extends StatelessWidget {
  const AtombergApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atomberg',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
