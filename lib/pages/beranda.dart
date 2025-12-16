import 'package:flutter/material.dart';
import 'package:mobile_css2/components/topBar.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  State<Beranda> createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  late List<DataChart> _chartData;
  late List<Color> _chartColors;

  @override
  void initState() {
    _chartData = getChartData();
    _chartColors = [
      const Color.fromARGB(255, 183, 87, 230),
      const Color.fromARGB(255, 231, 227, 113),
      const Color.fromARGB(255, 245, 60, 60),
      const Color.fromARGB(255, 134, 246, 94),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bagian Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: const Color.fromARGB(255, 239, 239, 239),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onSubmitted: (value) {
                print("Mencari: $value");
              },
            ),
          ),

          // Bagian Chart
          Expanded(
            child: SfCircularChart(
              title: ChartTitle(
                text: 'Tiket Berjalan',
                alignment: ChartAlignment.near,
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              series: <PieSeries<DataChart, String>>[
                PieSeries<DataChart, String>(
                  dataSource: _chartData,
                  xValueMapper: (DataChart data, _) => data.nama,
                  yValueMapper: (DataChart data, _) => data.jumlah,
                  pointColorMapper: (DataChart data, int index) =>
                      _chartColors[index],
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16), // Jarak antara chart dan bagian bawah
          // Judul bagian bawah
          const Padding(
            padding: EdgeInsets.only(left: 16.0),
            child: Text(
              "Tiket Saya",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 8), // Jarak antara judul dan grid

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.2,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildTiketCard(
                  title: 'Insiden',
                  count: 0,
                  icon: Icons.warning,
                  color: const Color.fromARGB(255, 158, 26, 26),
                ),
                _buildTiketCard(
                  title: 'Permasalahan',
                  count: 0,
                  icon: Icons.folder,
                  color: const Color.fromARGB(255, 231, 227, 113),
                ),
                _buildTiketCard(
                  title: 'Permintaan',
                  count: 2,
                  icon: Icons.bookmark,
                  color: const Color.fromARGB(255, 183, 87, 230),
                ),
                _buildTiketCard(
                  title: 'Change Request',
                  count: 0,
                  icon: Icons.edit_note,
                  color: const Color.fromARGB(255, 134, 246, 94),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Metode untuk membangun kartu
  Widget _buildTiketCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      color: color.withOpacity(0.7), // Mengatur opasitas untuk background
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                // Menggunakan Stack untuk efek outline
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Ikon untuk outline (warna hitam)
                    Icon(
                      icon,
                      size: 52, // Ukuran sedikit lebih besar
                      color: Colors.black,
                    ),
                    // Ikon utama (warna dengan opacity)
                    Icon(
                      icon,
                      size: 50, // Ukuran asli
                      color: color.withOpacity(0.9),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black.withOpacity(0.7),
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_right_alt, size: 30, color: Colors.black),
          ],
        ),
      ),
    );
  }

  List<DataChart> getChartData() {
    final List<DataChart> chartData = [
      DataChart('Permintaan', 151),
      DataChart('Permasalahan', 27),
      DataChart('Insiden', 62),
      DataChart('Change Request', 5),
    ];
    return chartData;
  }
}

class DataChart {
  const DataChart(this.nama, this.jumlah);
  final String nama;
  final int jumlah;
}
