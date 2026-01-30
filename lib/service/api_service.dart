import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.developer.atomberg-iot.com',
      // headers: {'Content-Type': 'application/json'},
    ),
  );

  void setToken(String token) {
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<List<dynamic>> getFans() async {
    final res = await dio.get('/v1/get_list_of_devices');
    return res.data['devices'].where((d) => d['type'] == 'FAN').toList();
  }

  Future<void> setFanPower(String? deviceId, bool isOn) async {
    await dio.post('/v1/send_command', data: {'power': isOn});
  }

  Future<void> setFanSpeed(String? deviceId, int speed) async {
    await dio.post('/v1/send_command', data: {'power': true, 'speed': speed});
  }
}
