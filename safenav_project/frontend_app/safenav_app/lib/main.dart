
// // import 'dart:async';
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_map/flutter_map.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:latlong2/latlong.dart';
// // import 'package:geolocator/geolocator.dart';
// // import 'package:device_info_plus/device_info_plus.dart';
// // //import 'package:audioplayers/audioplayers.dart';
// // //import 'package:vibration/vibration.dart';
// // void main() {
// //   runApp(const SafeNavApp());
// // }

// // class SafeNavApp extends StatelessWidget {
// //   const SafeNavApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       theme: ThemeData.dark(),
// //       home: const SafeNavHome(),
// //     );
// //   }
// // }

// // class SafeNavHome extends StatefulWidget {
// //   const SafeNavHome({super.key});

// //   @override
// //   State<SafeNavHome> createState() => _SafeNavHomeState();
// // }

// // class _SafeNavHomeState extends State<SafeNavHome> {
// //   // Your NGROK URL
// //   final String apiUrl = "https://unelicitable-clubby-kazuko.ngrok-free.dev/ping";

// //   String deviceId = "Loading ID...";
// //   String alertStatus = "Initializing GPS...";
// //   String recommendation = "Waiting for data...";
  
// //   // Default to a neutral location (e.g., center of a city) or stay at 0,0
// //   LatLng myLocation = const LatLng(0, 0);
// //   bool isLocationFixed = false;
// //   final player = AudioPlayer();
// //   bool alertTriggered = false;
  
// //   // Timer? _timer;
// //   // final MapController mapController = MapController();

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startSystem();
// //   }

// //   Future<void> _startSystem() async {
// //     try {
// //       // 1. Get Unique Device ID
// //       var deviceInfo = DeviceInfoPlugin();
// //       var androidInfo = await deviceInfo.androidInfo;
// //       setState(() {
// //         deviceId = "Phone_${androidInfo.model}_${androidInfo.id.substring(0, 4)}";
// //       });

// //       // 2. Request GPS Permission
// //       LocationPermission permission = await Geolocator.checkPermission();
// //       if (permission == LocationPermission.denied) {
// //         permission = await Geolocator.requestPermission();
// //       }
      
// //       if (permission == LocationPermission.deniedForever) {
// //         setState(() { alertStatus = "Location Permission Denied"; });
// //         return;
// //       }

// //       // 3. Start the 2-second Real-Time Loop
// //       _timer = Timer.periodic(const Duration(seconds: 2), (timer) => _updateAndFetch());
// //     } catch (e) {
// //       debugPrint("Setup Error: $e");
// //     }
// //   }

// //   Future<void> _updateAndFetch() async {
// //     try {
// //       // Get current sensor data
// //       Position pos = await Geolocator.getCurrentPosition(
// //           desiredAccuracy: LocationAccuracy.bestForNavigation
// //       );
      
// //       LatLng newLocation = LatLng(pos.latitude, pos.longitude);

// //       // PUSH to Backend 
// //       final response = await http.post(
// //         Uri.parse(apiUrl),
// //         headers: {"Content-Type": "application/json"},
// //         body: jsonEncode({
// //           "id": deviceId,
// //           "latitude": pos.latitude,
// //           "longitude": pos.longitude,
// //           "speed": pos.speed,
// //           "heading": pos.heading,
// //         }),
// //       ).timeout(const Duration(seconds: 5));

// //       if (response.statusCode == 200) {
// //         final data = jsonDecode(response.body);
        
// //         setState(() {
// //           myLocation = newLocation;
// //           isLocationFixed = true;
          
// //           // Update Alerts
// //         List alerts = data["alerts"] ?? [];
// // //          List alerts = data["alerts"] ?? [];

// // // if (alerts.isNotEmpty && !alertTriggered) {
// // //   alertTriggered = true;

// // //   // 🔊 SOUND
// // //   player.play(AssetSource('beep.mp3'));

// // //   // 📳 VIBRATION (no await)
// // //   Vibration.vibrate(duration: 500);
// // // }

// // // if (alerts.isEmpty) {
// // //   alertTriggered = false;
// // // }

// //   // 📳 VIBRATION
// //   // if (await Vibration.hasVibrator() ?? false) {
// //   //   Vibration.vibrate(duration: 500);
// //   // }
// //   // Vibration.vibrate(duration: 500);
// // }

// // // Reset
// // if (alerts.isEmpty) {
// //   alertTriggered = false;
// // }
// //           alertStatus = alerts.isNotEmpty ? alerts.join("\n") : "Path Clear";
// //           recommendation = data["recommendation"] ?? "Safe to proceed";
          
// //           // Move map to follow user
// //           mapController.move(myLocation, 17);
// //         });
// //       }
// //     } catch (e) {
// //       setState(() {
// //         alertStatus = "Connection Error";
// //         recommendation = "Check backend/Ngrok status";
// //       });
// //     }
// //   }

// //   @override
// //   void dispose() {
// //     _timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("SafeNav: $deviceId"),
// //         backgroundColor: Colors.redAccent,
// //       ),
// //       body: Column(
// //         children: [
// //           Expanded(
// //             child: Stack(
// //               children: [
// //                 FlutterMap(
// //                   mapController: mapController,
// //                   options: MapOptions(
// //                     initialCenter: myLocation,
// //                     initialZoom: 17,
// //                   ),
// //                   children: [
// //                     TileLayer(
// //                       urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
// //                       // FIX FOR 403 ERROR:
// //                       userAgentPackageName: 'com.example.safenav_app',
// //                     ),
// //                     if (isLocationFixed)
// //                       MarkerLayer(
// //                         markers: [
// //                           Marker(
// //                             point: myLocation,
// //                             width: 50,
// //                             height: 50,
// //                             child: const Icon(Icons.navigation, color: Colors.blue, size: 40),
// //                           ),
// //                         ],
// //                       ),
// //                   ],
// //                 ),
// //                 // Show a loading overlay if GPS isn't ready
// //                 if (!isLocationFixed)
// //                   Container(
// //                     color: Colors.black54,
// //                     child: const Center(
// //                       child: Column(
// //                         mainAxisSize: MainAxisSize.min,
// //                         children: [
// //                           CircularProgressIndicator(color: Colors.redAccent),
// //                           SizedBox(height: 10),
// //                           Text("Acquiring GPS Signal...", style: TextStyle(color: Colors.white)),
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //               ],
// //             ),
// //           ),
          
// //           // SMARTCOOP PANEL
// //           Container(
// //             padding: const EdgeInsets.all(20),
// //             width: double.infinity,
// //             decoration: BoxDecoration(
// //               // color: alertStatus.contains("Risk") || alertStatus.contains("Error") 
// //               //     ? Colors.red.shade900 
// //               //     : Colors.grey.shade900,
// //               color: alertStatus.contains("COLLISION") 
// //     ? Colors.red 
// //     : Colors.grey.shade900,
// //               borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
// //             ),
// //             child: Column(
// //               children: [
// //               Text(
// //   alertStatus,
// //   style: TextStyle(
// //     fontSize: 20,
// //     fontWeight: FontWeight.bold,
// //     color: Colors.white,
// //   ),
// // ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   "INSTRUCTION: $recommendation",
// //                   style: const TextStyle(fontSize: 15, color: Colors.yellowAccent),
// //                   textAlign: TextAlign.center,
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:http/http.dart' as http;
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:device_info_plus/device_info_plus.dart';

// void main() {
//   runApp(const SafeNavApp());
// }

// class SafeNavApp extends StatelessWidget {
//   const SafeNavApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark(),
//       home: const SafeNavHome(),
//     );
//   }
// }

// class SafeNavHome extends StatefulWidget {
//   const SafeNavHome({super.key});

//   @override
//   State<SafeNavHome> createState() => _SafeNavHomeState();
// }

// class _SafeNavHomeState extends State<SafeNavHome> {
//   // Your NGROK URL
//   final String apiUrl = "https://unelicitable-clubby-kazuko.ngrok-free.dev/ping";

//   String deviceId = "Loading ID...";
//   String alertStatus = "Initializing GPS...";
//   String recommendation = "Waiting for data...";
  
//   // Default to a neutral location (e.g., center of a city) or stay at 0,0
//   LatLng myLocation = const LatLng(0, 0);
//   bool isLocationFixed = false;
  
//   Timer? _timer;
//   final MapController mapController = MapController();

//   @override
//   void initState() {
//     super.initState();
//     _startSystem();
//   }

//   Future<void> _startSystem() async {
//     try {
//       // 1. Get Unique Device ID
//       var deviceInfo = DeviceInfoPlugin();
//       var androidInfo = await deviceInfo.androidInfo;
//       setState(() {
//         deviceId = "Phone_${androidInfo.model}_${androidInfo.id.substring(0, 4)}";
//       });

//       // 2. Request GPS Permission
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//       }
      
//       if (permission == LocationPermission.deniedForever) {
//         setState(() { alertStatus = "Location Permission Denied"; });
//         return;
//       }

//       // 3. Start the 2-second Real-Time Loop
//       _timer = Timer.periodic(const Duration(seconds: 2), (timer) => _updateAndFetch());
//     } catch (e) {
//       debugPrint("Setup Error: $e");
//     }
//   }

//   Future<void> _updateAndFetch() async {
//     try {
//       // Get current sensor data
//       Position pos = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.bestForNavigation
//       );
      
//       LatLng newLocation = LatLng(pos.latitude, pos.longitude);

//       // PUSH to Backend
//       final response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "id": deviceId,
//           "latitude": pos.latitude,
//           "longitude": pos.longitude,
//           "speed": pos.speed,
//           "heading": pos.heading,
//         }),
//       ).timeout(const Duration(seconds: 5));

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
        
//         setState(() {
//           myLocation = newLocation;
//           isLocationFixed = true;
          
//           // Update Alerts
//           List alerts = data["alerts"] ?? [];
//           alertStatus = alerts.isNotEmpty ? alerts.join("\n") : "Path Clear";
//           recommendation = data["recommendation"] ?? "Safe to proceed";
          
//           // Move map to follow user
//           mapController.move(myLocation, 17);
//         });
//       }
//     } catch (e) {
//       setState(() {
//         alertStatus = "Connection Error";
//         recommendation = "Check backend/Ngrok status";
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("SafeNav: $deviceId"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: Stack(
//               children: [
//                 FlutterMap(
//                   mapController: mapController,
//                   options: MapOptions(
//                     initialCenter: myLocation,
//                     initialZoom: 17,
//                   ),
//                   children: [
//                     TileLayer(
//                       urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                       // FIX FOR 403 ERROR:
//                       userAgentPackageName: 'com.example.safenav_app',
//                     ),
//                     if (isLocationFixed)
//                       MarkerLayer(
//                         markers: [
//                           Marker(
//                             point: myLocation,
//                             width: 50,
//                             height: 50,
//                             child: const Icon(Icons.navigation, color: Colors.blue, size: 40),
//                           ),
//                         ],
//                       ),
//                   ],
//                 ),
//                 // Show a loading overlay if GPS isn't ready
//                 if (!isLocationFixed)
//                   Container(
//                     color: Colors.black54,
//                     child: const Center(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           CircularProgressIndicator(color: Colors.redAccent),
//                           SizedBox(height: 10),
//                           Text("Acquiring GPS Signal...", style: TextStyle(color: Colors.white)),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
          
//           // SMARTCOOP PANEL
//           Container(
//             padding: const EdgeInsets.all(20),
//             width: double.infinity,
//             decoration: BoxDecoration(
//               color: alertStatus.contains("Risk") || alertStatus.contains("Error") 
//                   ? Colors.red.shade900 
//                   : Colors.grey.shade900,
//               borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             child: Column(
//               children: [
//                 Text(
//                   alertStatus,
//                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "INSTRUCTION: $recommendation",
//                   style: const TextStyle(fontSize: 15, color: Colors.yellowAccent),
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:device_info_plus/device_info_plus.dart';

void main() {
  runApp(const SafeNavApp());
}

class SafeNavApp extends StatelessWidget {
  const SafeNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const SafeNavHome(),
    );
  }
}

class SafeNavHome extends StatefulWidget {
  const SafeNavHome({super.key});

  @override
  State<SafeNavHome> createState() => _SafeNavHomeState();
}

class _SafeNavHomeState extends State<SafeNavHome> {
  final String apiUrl =
      "https://unelicitable-clubby-kazuko.ngrok-free.dev/ping";

  String deviceId = "Loading ID...";
  String alertStatus = "Initializing GPS...";
  String recommendation = "Waiting for data...";

  LatLng myLocation = const LatLng(0, 0);
  bool isLocationFixed = false;

  Timer? _timer;
  final MapController mapController = MapController();

  @override
  void initState() {
    super.initState();
    _startSystem();
  }

  Future<void> _startSystem() async {
    try {
      var deviceInfo = DeviceInfoPlugin();
      var androidInfo = await deviceInfo.androidInfo;

      setState(() {
        deviceId =
            "Phone_${androidInfo.model}_${androidInfo.id.substring(0, 4)}";
      });

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          alertStatus = "Location Permission Denied";
        });
        return;
      }

      _timer = Timer.periodic(
        const Duration(seconds: 2),
        (timer) => _updateAndFetch(),
      );
    } catch (e) {
      debugPrint("Setup Error: $e");
    }
  }

  Future<void> _updateAndFetch() async {
    try {
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.bestForNavigation,
      );

      LatLng newLocation = LatLng(pos.latitude, pos.longitude);

      final response = await http
          .post(
            Uri.parse(apiUrl),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "id": deviceId,
              "latitude": pos.latitude,
              "longitude": pos.longitude,
              "speed": pos.speed,
              "heading": pos.heading,
            }),
          )
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          myLocation = newLocation;
          isLocationFixed = true;

          List alerts = data["alerts"] ?? [];

          alertStatus =
              alerts.isNotEmpty ? alerts.join("\n") : "Path Clear";

          recommendation =
              data["recommendation"] ?? "Safe to proceed";

          mapController.move(myLocation, 17);
        });
      }
    } catch (e) {
      setState(() {
        alertStatus = "Connection Error";
        recommendation = "Check backend/Ngrok status";
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // 🔴 ALERT COLOR LOGIC (FIXED HERE)
  Color getAlertColor() {
    if (alertStatus.contains("Risk") ||
        alertStatus.contains("Error") ||
        alertStatus.contains("COLLISION")) {
      return Colors.red.shade900;
    }
    return Colors.grey.shade900;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SafeNav: $deviceId"),
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    initialCenter: myLocation,
                    initialZoom: 17,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                      userAgentPackageName: 'com.example.safenav_app',
                    ),
                    if (isLocationFixed)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: myLocation,
                            width: 50,
                            height: 50,
                            child: const Icon(
                              Icons.navigation,
                              color: Colors.blue,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),

                if (!isLocationFixed)
                  Container(
                    color: Colors.black54,
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(
                              color: Colors.redAccent),
                          SizedBox(height: 10),
                          Text(
                            "Acquiring GPS Signal...",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // 🔴 SMART ALERT PANEL
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: getAlertColor(), // ✅ clean usage
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Text(
                  alertStatus,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "INSTRUCTION: $recommendation",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.yellowAccent,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}