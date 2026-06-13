import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:device_info_plus/device_info_plus.dart';

class LiveSafeNavService {
  final String serverUrl = "https://unelicitable-clubby-kazuko.ngrok-free.dev/ping"; 
  String? deviceId;

  Future<void> init() async {
    // Get unique ID so the backend knows which phone is which
    var deviceInfo = DeviceInfoPlugin();
    var androidInfo = await deviceInfo.androidInfo;
    deviceId = androidInfo.model + "_" + androidInfo.id;
  }

  void startLiveSystem(Function(Map) onUpdate) {
    // Ping every 2 seconds
    Timer.periodic(Duration(seconds: 2), (timer) async {
      Position pos = await Geolocator.getCurrentPosition();

      final response = await http.post(
        Uri.parse(serverUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": deviceId,
          "latitude": pos.latitude,
          "longitude": pos.longitude,
          "speed": pos.speed,      // m/s from GPS
          "heading": pos.heading,  // degrees from GPS
        }),
      );

      if (response.statusCode == 200) {
        onUpdate(jsonDecode(response.body));
      }
    });
  }
}