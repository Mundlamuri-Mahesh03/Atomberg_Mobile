import 'package:flutter/material.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../service/api_service.dart';

class FanControlScreen extends StatefulWidget {
  final String deviceId;
  final bool initialPower;
  final int initialSpeed;

  const FanControlScreen({
    super.key,
    required this.deviceId,
    required this.initialPower,
    required this.initialSpeed,
  });

  @override
  State<FanControlScreen> createState() => _FanControlScreenState();
}

class _FanControlScreenState extends State<FanControlScreen> {
  final ApiService api = ApiService();

  late bool isOn;
  late int speed;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    isOn = widget.initialPower;
    speed = widget.initialSpeed;
  }

  Future<void> togglePower(bool value) async {
    setState(() => isLoading = true);

    try {
      await api.setFanPower(widget.deviceId, value);
      setState(() => isOn = value);
    } catch (e) {
      _showError("Failed to change power");
    }

    setState(() => isLoading = false);
  }

  Future<void> changeSpeed(int newSpeed) async {
    setState(() => isLoading = true);

    try {
      await api.setFanSpeed(widget.deviceId, newSpeed);
      setState(() => speed = newSpeed);
    } catch (e) {
      _showError("Failed to change speed");
    }

    setState(() => isLoading = false);
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Fan Control",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Power",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          Switch(value: isOn, onChanged: isLoading ? null : togglePower),

          const SizedBox(height: 24),

          const Text(
            "Speed",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          Slider(
            min: 1,
            max: 6,
            divisions: 5,
            label: speed.toString(),
            value: speed.toDouble(),
            onChanged: (!isOn || isLoading)
                ? null
                : (val) => changeSpeed(val.toInt()),
          ),
        ],
      ),
    );
  }
}
