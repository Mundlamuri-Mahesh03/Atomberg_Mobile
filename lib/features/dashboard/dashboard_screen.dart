import 'package:atomberg_mobile/service/api_service.dart';
import 'package:flutter/material.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../service/api_service.dart';
import '../fan_control/fan_control_screen.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "My Fans",
      child: FutureBuilder<List<dynamic>>(
        future: api.getFans(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
           
            return const Center(child: Text("Failed to load fans"));
          }
          final fans = snapshot.data ?? [];

          if (fans.isEmpty) {
            return const Center(child: Text("No fans found"));
          }

          return ListView.builder(
            itemCount: fans.length,
            itemBuilder: (context, index) {
              final fan = fans[index];
              final state = fan['state'] ?? {};

              final bool isOn = state['power'] ?? false;
              final int speed = state['speed'] ?? 1;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.air),
                  title: Text(fan['name'] ?? 'Fan'),
                  subtitle: Text(isOn ? "Speed: $speed" : "Off"),
                  trailing: Switch(
                    value: isOn,
                    onChanged: null, // only navigate from dashboard
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FanControlScreen(
                          deviceId: fan['id'],
                          initialPower: isOn,
                          initialSpeed: speed,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
