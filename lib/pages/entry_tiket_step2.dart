import 'package:flutter/material.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/topBar.dart';

class EntryTiketStep2 extends StatefulWidget {
  const EntryTiketStep2({super.key});

  @override
  State<EntryTiketStep2> createState() => _EntryTiketStep2State();
}

class _EntryTiketStep2State extends State<EntryTiketStep2> {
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
            CustomDropdownField(
              label: 'Aplikasi',
              hintText: 'Pilih Aplikasi',
              options: [
                'DWH-MIS',
                'OLIBS724 Syariah',
                'Regulatory Report',
                'Surrounding',
                'Switching',
              ],
            ),
            CustomDropdownField(
              label: 'Cabang',
              hintText: 'Pilih Cabang',
              options: [
                'Autoreport',
                'Batchproses',
                'Gateway',
                'OLIBSBE Syariah',
                'OLIBSFE Syariah',
                'Security',
              ],
            ),
            CustomInputField(
              label: 'Jenis Aplikasi',
              hintText: 'Core Bank System',
              readOnly: true,
              // controller: _nomorReferensiController,
            ),

            const SizedBox(height: 32),

            // Tombol "Selanjutnya"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomNavigationButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/entrytiket');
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
                  label: 'Selanjutnya',
                  icon: Icons.arrow_forward,
                  backgroundColor: const Color.fromARGB(255, 103, 58, 183),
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
        _StepIndicator(number: 3, text: 'Pengaduan', isActive: false),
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
