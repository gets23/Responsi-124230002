import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String name;
  final String city;
  final String rating;
  final String imageUrl;
  final VoidCallback onTap;

  const CustomCard({
    super.key,
    required this.name,
    required this.city,
    required this.rating,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
              child: Image.network(imageUrl, width: 100, height: 80, fit: BoxFit.cover,
                  errorBuilder: (ctx, err, stack) => const SizedBox(width: 100, height: 80, child: Icon(Icons.broken_image))),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text("📍 $city", style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 4),
                  Row(children: [const Icon(Icons.star, size: 16, color: Colors.amber), Text(rating)]),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}