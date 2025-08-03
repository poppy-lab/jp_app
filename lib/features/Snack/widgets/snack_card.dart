import 'package:flutter/material.dart';

class SnackCard extends StatelessWidget {
  final String title;
  final String price;
  final String imagePath;
  final int likes;

  const SnackCard({
    super.key,
    required this.title,
    required this.price,
    required this.imagePath,
    this.likes = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0x1FFFFFFF), // ~12% Weiß (statt withOpacity(0.12))
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Image.asset(imagePath, height: 80),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(price, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite, color: Colors.pinkAccent, size: 16),
              const SizedBox(width: 4),
              Text('$likes', style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }
}
