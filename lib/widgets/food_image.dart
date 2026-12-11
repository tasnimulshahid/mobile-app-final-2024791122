import 'package:flutter/material.dart';
class FoodImage extends StatelessWidget {
  final String url;
  final double width, height;
  const FoodImage({super.key, required this.url, required this.width, required this.height});
  Widget fallback() => Container(width: width, height: height, color: const Color(0xFFE8EFE6), child: const Icon(Icons.restaurant, color: Color(0xFF1B4332), size: 36));
  @override
  Widget build(BuildContext context) {
    if (url.startsWith('assets/')) return Image.asset(url, width: width, height: height, fit: BoxFit.cover, errorBuilder: (_,e,s) => fallback());
    return Image.network(url, width: width, height: height, fit: BoxFit.cover, errorBuilder: (_,e,s) => fallback());
  }
}
