import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  Future<void> login({required String email, required String password}) async {
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );

    // Simulasi panggilan ke API backend.
    // Ganti ini dengan logika panggilan API Anda yang sebenarnya.
    try {
      await Future.delayed(const Duration(seconds: 2));

      // Jika login berhasil, tampilkan pesan sukses.
      // Anda bisa menambahkan respons dari server di sini, misalnya token.
      Get.back(); // Menutup dialog loading
      Get.snackbar(
        'Login Sukses',
        'Selamat datang kembali!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      
      // Catatan: Navigasi akan ditangani di halaman Login setelah pemanggilan ini.
      
    } catch (e) {
      // Jika login gagal, tutup dialog dan tampilkan pesan error.
      Get.back();
      Get.snackbar(
        'Login Gagal',
        'Email atau password salah. Silakan coba lagi.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}