import 'package:flutter/material.dart';

// Widget dropdown yang akan menampilkan daftar opsi di atas konten lain
class CustomDropdownField extends StatefulWidget {
  final String label;
  final String hintText;
  final List<String> options;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.hintText,
    required this.options,
  });

  @override
  State<CustomDropdownField> createState() => _CustomDropdownFieldState();
}

class _CustomDropdownFieldState extends State<CustomDropdownField> {
  // Nilai yang dipilih dari dropdown
  String? _selectedValue;
  
  // OverlayEntry digunakan untuk menampilkan daftar opsi di atas widget lain
  OverlayEntry? _overlayEntry;
  
  // Key global untuk mendapatkan posisi dan ukuran widget dropdown di layar
  final GlobalKey _dropdownKey = GlobalKey();

  // Metode ini membuat dan menampilkan OverlayEntry
  void _showDropdownOverlay() {
    // Memastikan tidak ada overlay yang sudah terbuka
    if (_overlayEntry != null) {
      return;
    }

    // Mendapatkan posisi dan ukuran dari widget dropdown
    final RenderBox renderBox = _dropdownKey.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    // Membuat OverlayEntry baru
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + size.height + 5, // Tampilkan di bawah widget dropdown
        width: size.width,
        child: Material(
          elevation: 4.0,
          borderRadius: BorderRadius.circular(8),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              // Menyesuaikan tinggi dengan jumlah opsi, maksimum 200 piksel
              maxHeight: 200, 
            ),
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: widget.options.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    // Update state dengan opsi yang dipilih dan hapus overlay
                    setState(() {
                      _selectedValue = widget.options[index];
                    });
                    _hideDropdownOverlay();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    child: Text(widget.options[index]),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );

    // Memasukkan OverlayEntry ke dalam Overlay
    Overlay.of(context).insert(_overlayEntry!);
  }

  // Metode ini untuk menyembunyikan OverlayEntry
  void _hideDropdownOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _hideDropdownOverlay(); // Pastikan overlay dihapus saat widget dibuang
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          
          GestureDetector(
            key: _dropdownKey, // Menggunakan GlobalKey untuk mendapatkan posisi
            onTap: () {
              // Jika overlay terbuka, tutup. Jika tertutup, buka.
              if (_overlayEntry == null) {
                _showDropdownOverlay();
              } else {
                _hideDropdownOverlay();
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _selectedValue ?? widget.hintText,
                    style: TextStyle(
                      color: _selectedValue == null ? Colors.grey : Colors.black,
                    ),
                  ),
                  Icon(
                    _overlayEntry != null ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
