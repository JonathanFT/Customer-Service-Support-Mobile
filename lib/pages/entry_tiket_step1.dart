import 'package:flutter/material.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/topBar.dart';

class EntryTiket extends StatefulWidget {
  const EntryTiket({super.key});

  @override
  State<EntryTiket> createState() => _EntryState();
}

class _EntryState extends State<EntryTiket> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul
            const Text(
              "Create Ticket",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            // Navigasi 
            _buildStepper(),
            const SizedBox(height: 24),
            
            // Divider
            const SizedBox(height: 24),

            // Form Fields - Menggunakan widget kustom
            CustomInputField(
              label: 'Bank',
              hintText: 'Bank Aceh Syh',
              readOnly: true,
            ),
            CustomDropdownField(
              label: 'Cabang',
              hintText: 'Pilih Cabang',
              options: const [
                'DC Sentul',
                'Kantor Cabang Bener Meriah',
                'Kantor Cabang Mireun',
                'Kantor Cabang Blang Keujeren',
                'Kantor Cabang Blang Pidie',
              ],
            ),
            CustomInputField(
              label: 'Nomor Referensi',
              hintText: 'Nomor Referensi',
              // controller: _nomorReferensiController,
            ),
            CustomInputField(
              label: 'Bagian',
              hintText: 'Bagian',
            ),
            
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomNavigationButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/entrytiketstep2');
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
        _StepIndicator(number: 2, text: 'Aplikasi', isActive: false),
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
            color: isActive ? const Color.fromARGB(255, 103, 58, 183) : Colors.grey[300],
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