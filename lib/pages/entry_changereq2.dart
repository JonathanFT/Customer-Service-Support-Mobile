import 'package:flutter/material.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/topBar.dart';

class EntryChangereq2 extends StatelessWidget {
  const EntryChangereq2({super.key});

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

            CustomInputField(label: 'Subject', hintText: 'Berikan Subject'),

            CustomDropdownField(
              label: 'Type',
              hintText: 'Pilih Type Change Request',
              options: const [
                'Error',
                'Modification',
                'Error',
              ],
            ),

            CustomDropdownField(
              label: 'Impact',
              hintText: 'Pilih Impact',
              options: const [
                'Branch Operation Stop',
                'Account Balance or Interest Calculation',
                'Balance Sheet and Income Statement',
                'Customer Statement/Advice',
                'Other Error',
              ],
            ),

            CustomInputField(label: 'Deskripsi', hintText: 'Berikan Deskripsi'),

            CustomDropdownField(
              label: 'Support Information/Document',
              hintText: 'Pilih Type Support Information/Document',
              options: const [
                'Print Screens',
                'Reports',
                'Others, Please Specify',
              ],
            ),

            CustomInputField(label: 'Keterangan', hintText: 'Berikan Keterangan'),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}
