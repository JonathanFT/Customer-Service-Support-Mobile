import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_css2/controllers/auth_controller.dart';
import './pages/splashscreen.dart';

void main() {
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobile CSS2',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      // Menggunakan home untuk halaman awal
      home: const SplashScreen(),
    );
  }
}