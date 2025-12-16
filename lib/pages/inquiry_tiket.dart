import 'package:flutter/material.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/tombol.dart';
import 'package:mobile_css2/components/topBar.dart';

class InquiryTiket extends StatefulWidget {
  const InquiryTiket({super.key});

  @override
  State<InquiryTiket> createState() => _InquiryState();
}

class _InquiryState extends State<InquiryTiket> {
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
              "Daftar Tiket",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Form Fields
            CustomInputField(
              label: 'Keyword',
              hintText: 'Masukan Keyword',
            ),
            CustomDropdownField(
              label: 'Tipe Tiket',
              hintText: 'Pilih Tipe Tiket',
              options: const [
                'Permasalahan',
                'Insiden',
                'Permintaan',
              ],
            ),
            CustomDropdownField(
              label: 'Kategori',
              hintText: 'Pilih Kategori',
              options: const [
                'K1 - Human Error',
                'K2 - Aplikasi',
                'K3 - Database',
                'K4 - Network',
                'K9 - Lain-lain',
              ],
            ),
            CustomDropdownField(
              label: 'Aplikasi',
              hintText: 'Pilih Aplikasi',
              options: const [
                'DWH-MIS',
                'OLIBS724 Syariah',
                'Regulatory Report',
                'Surrounding',
                'Switching',
              ],
            ),
            CustomDropdownField(
              label: 'Status Tiket',
              hintText: 'Pilih Status Tiket',
              options: const [
                '1 - New Issue',
                '2 - Escalated to Pimpinan TSI',
                '3 - Closed by Staff TSI',
                '4 - Rejected by Staff TSI',
                '5 -Closed by Pimpinan TSI',
              ],
            ),
            
            const SizedBox(height: 16),

            Tombol(
              text: 'Generate',
              color: const Color.fromARGB(255, 137, 48, 41), 
              width: 500, 
              textStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
              onPressed: (){
              print('Menampilkan data');
            }),

            Tombol(
              text: 'Reset',
              color: const Color.fromARGB(255, 137, 48, 41), 
              width: 500, 
              textStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
              onPressed: (){
              print('Menampilkan data');
            }),
          ],
        ),
      ),
    );
  }
}