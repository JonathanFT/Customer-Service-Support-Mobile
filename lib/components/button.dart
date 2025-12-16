import 'package:flutter/material.dart';

// Widget tombol yang dapat disesuaikan untuk navigasi
class CustomNavigationButton extends StatelessWidget {
  // Fungsi yang akan dieksekusi saat tombol ditekan
  final VoidCallback onPressed;
  
  // Teks yang akan ditampilkan pada tombol
  final String label;

  // Ikon yang akan ditampilkan di samping teks
  final IconData icon;

  // Warna latar belakang tombol
  final Color backgroundColor;

  // Warna teks dan ikon
  final Color foregroundColor;

  // Menentukan apakah ikon berada di sisi kanan (true) atau kiri (false)
  final bool iconOnRight;

  const CustomNavigationButton({
    super.key,
    required this.onPressed,
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    this.iconOnRight = true, // Default: ikon berada di kanan
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Agar Row tidak mengambil ruang berlebih
        children: [
          // Tampilkan ikon di kiri jika iconOnRight = false
          if (!iconOnRight) ...[
            Icon(icon, size: 16),
            const SizedBox(width: 8),
          ],
          
          Text(label),

          // Tampilkan ikon di kanan jika iconOnRight = true
          if (iconOnRight) ...[
            const SizedBox(width: 8),
            Icon(icon, size: 16),
          ],
        ],
      ),
    );
  }
}