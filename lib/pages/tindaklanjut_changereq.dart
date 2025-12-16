import 'package:flutter/material.dart';
import 'package:mobile_css2/components/topBar.dart';

class TindaklanjutChangereq extends StatefulWidget {
  const TindaklanjutChangereq({super.key});

  @override
  State<TindaklanjutChangereq> createState() => _TindaklanjutChangereqState();
}

class _TindaklanjutChangereqState extends State<TindaklanjutChangereq> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: const Center(child: Text("Ini halaman Tindak Lanjut Change Request")),
    );
  }
}