import 'package:flutter/material.dart';

class Tombol extends StatelessWidget {
  final String text;
  final Color? color;
  final double? width;
  final TextStyle? textStyle;
  final VoidCallback onPressed;

  const Tombol({
    super.key,
    required this.text,
    this.color,
    this.width,
    this.textStyle,
    required this.onPressed, 
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: Text(text, style: textStyle),
      ),
    );
  }
}
