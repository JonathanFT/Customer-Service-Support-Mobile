import 'package:flutter/material.dart';
import 'package:mobile_css2/components/topBar.dart';

class LaporanLengkap extends StatefulWidget {
  const LaporanLengkap({super.key});

  @override
  State<LaporanLengkap> createState() => _LaporanLengkapState();
}

class _LaporanLengkapState extends State<LaporanLengkap> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: const Center(child: Text("Ini halaman Laporan Log")),
    );
  }
}