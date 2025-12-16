import 'package:flutter/material.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/topBar.dart';

class EntryChangereq extends StatelessWidget {
  const EntryChangereq({super.key});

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
            const Text(
              "Create Change Request",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            CustomInputField(
              label: 'Nama Bank',
              hintText: 'Bank Aceh Syh',
              readOnly: true,
            ),

            CustomInputField(
              label: 'PIC/Contact Person',
              hintText: 'PIC/Contact Person',
            ),
            
            CustomInputField(
              label: 'Produk/Module',
              hintText: 'Pilih Produk',
            ),

            CustomInputField(
              label: 'Produk/Module',
              hintText: 'Pilih Produk',
            ),

            CustomInputField(
              label: 'Customer Request No.',
              hintText: 'Customer Request No.',
            ),

            CustomInputField(
              label: 'Date',
              hintText: 'Date',
            ),
            
            CustomInputField(
              label: 'Version',
              hintText: 'Version',
            ),
          Row(mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomNavigationButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/entrycr2');
                  },
                  label: 'Selanjutnya',
                  icon: Icons.arrow_forward,
                  backgroundColor: const Color.fromARGB(255, 103, 58, 183),
                  foregroundColor: Colors.white,
                  iconOnRight: true,
                ),
          ],)
          ],
        ),
      ),
    );
  }
}
