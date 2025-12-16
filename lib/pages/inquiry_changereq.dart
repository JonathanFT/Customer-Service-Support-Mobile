import 'package:flutter/material.dart';
import 'package:mobile_css2/components/topBar.dart';

class InquiryChangereq extends StatefulWidget {
  const InquiryChangereq({super.key});

  @override
  State<InquiryChangereq> createState() => _InquiryChangereqState();
}

class _InquiryChangereqState extends State<InquiryChangereq> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: const Center(child: Text("Ini halaman Inquiry Change Request")),
    );
  }
}