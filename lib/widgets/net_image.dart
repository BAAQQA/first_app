import 'package:flutter/material.dart';

class NetImage extends StatelessWidget {
  final String url;
  final double size;
  final double iconSize;

  const NetImage({super.key, required this.url, required this.size, double? iconSize})
      : iconSize = iconSize ?? size;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stack) =>
          Icon(Icons.sports_soccer, size: iconSize, color: Colors.white24),
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : SizedBox(width: size, height: size),
    );
  }
}
