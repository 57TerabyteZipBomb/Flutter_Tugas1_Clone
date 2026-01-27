import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final double fontSize;
  final Color? color;
  final EdgeInsetsGeometry margin;

  const SectionTitle({
    super.key,
    required this.title,
    this.fontSize = 16,
    this.color,
    this.margin = const EdgeInsets.only(bottom: 8),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: Text(
        title,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: color ?? Colors.blue.shade700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
