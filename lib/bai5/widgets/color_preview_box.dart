import 'package:flutter/material.dart';

class ColorPreviewBox extends StatelessWidget {
  final Color color;
  final double size;

  const ColorPreviewBox({
    super.key,
    required this.color,
    this.size = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Colors.white, width: 4),
      ),
      child: Center(
        child: Icon(
          Icons.color_lens,
          size: size * 0.4,
          color: color.computeLuminance() > 0.5 ? Colors.black54 : Colors.white70,
        ),
      ),
    );
  }
}
