import 'package:flutter/material.dart';
import 'package:mobile_css2/components/topBar.dart';

class LaporanLog extends StatefulWidget {
  const LaporanLog({super.key});

  @override
  State<LaporanLog> createState() => _LaporanState();
}

class _LaporanState extends State<LaporanLog> {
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