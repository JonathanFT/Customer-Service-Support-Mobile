import 'package:flutter/material.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/topBar.dart';

class EntryTiketStep3 extends StatefulWidget {
  const EntryTiketStep3({super.key});

  @override
  State<EntryTiketStep3> createState() => _EntryTiketStep2State();
}

class _EntryTiketStep2State extends State<EntryTiketStep3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // <--- Tambahkan 'return' di sini
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul "Create Ticket"
            const Text(
              "Create Ticket",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Stepper/Navigasi Langkah
            _buildStepper(),
            const SizedBox(height: 24),

            // Divider
            const SizedBox(height: 24),

            // Form Fields - Menggunakan widget kustom
            CustomInputField(label: 'Judul', hintText: 'Judul'),
            CustomInputField(label: 'Deskripsi', hintText: 'Deskripsi'),

            const SizedBox(height: 32),

            // Tombol "Selanjutnya"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomNavigationButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/entrytiketstep2');
                  },
                  label: 'Sebelumnya',
                  icon: Icons.arrow_back,
                  backgroundColor: const Color.fromARGB(255, 103, 58, 183),
                  foregroundColor: Colors.white,
                  iconOnRight: false,
                ),

                CustomNavigationButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/entrytiketstep3');
                  },
                  label: 'Submit',
                  icon: Icons.arrow_forward,
                  backgroundColor: const Color.fromARGB(255, 247, 190, 68),
                  foregroundColor: Colors.white,
                  iconOnRight: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk Stepper (Langkah-langkah) - tetap di file ini
  Widget _buildStepper() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StepIndicator(number: 1, text: 'Pelapor', isActive: true),
        _StepIndicator(number: 2, text: 'Aplikasi', isActive: true),
        _StepIndicator(number: 3, text: 'Pengaduan', isActive: true),
      ],
    );
  }
}

// Widget kustom untuk indikator langkah - tetap di file ini
class _StepIndicator extends StatelessWidget {
  final int number;
  final String text;
  final bool isActive;

  const _StepIndicator({
    required this.number,
    required this.text,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isActive
                ? const Color.fromARGB(255, 103, 58, 183)
                : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$number',
              style: TextStyle(
                color: isActive ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: isActive ? Colors.black : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
