import 'package:atomberg_mobile/core/api/api_client.dart';
import 'package:atomberg_mobile/core/storage/secure_storage.dart';
import 'package:flutter/material.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../dashboard/dashboard_screen.dart';
import 'package:dio/dio.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final apiKeyCtrl = TextEditingController();
  final refreshTokenCtrl = TextEditingController();

  void handleLogin() async {
    final apiKey = apiKeyCtrl.text.trim();
    final refreshToken = refreshTokenCtrl.text.trim();

    if (apiKey.isEmpty || refreshToken.isEmpty) return;

    try {
      // Call Atomberg token API
      final res = await ApiClient.dio.post(
        '/auth/token',
        data: {'grant_type': 'refresh_token', 'refresh_token': refreshToken},
        options: Options(headers: {'x-api-key': apiKey}),
      );

      final accessToken = res.data['access_token'];

      // Save to secure storage
      await SecureStorage.saveToken('accessToken', accessToken);
      await SecureStorage.saveToken('apiKey', apiKey);
      await SecureStorage.saveToken('refreshToken', refreshToken);

      // Set token in ApiService
      ApiClient.dio.options.headers['Authorization'] = 'Bearer $accessToken';

      // Navigate to Dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Connect Atomberg",
      child: Column(
        children: [
          TextField(
            controller: apiKeyCtrl,
            decoration: const InputDecoration(labelText: "API Key"),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: refreshTokenCtrl,
            decoration: const InputDecoration(labelText: "Refresh Token"),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: handleLogin,
              child: const Text("Connect"),
            ),
          ),
        ],
      ),
    );
  }
}
