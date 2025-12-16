import 'package:flutter/material.dart';
import 'package:mobile_css2/components/topBar.dart';

class TindakLanjutTiket extends StatefulWidget {
  const TindakLanjutTiket({super.key});

  @override
  State<TindakLanjutTiket> createState() => _TindakLanjutState();
}

class _TindakLanjutState extends State<TindakLanjutTiket> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: const Center(child: Text("Ini halaman Tindak Lanjut Tiket")),
    );
  }
}