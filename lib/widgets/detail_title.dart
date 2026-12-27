import 'package:flutter/material.dart';

class DetailTitle extends StatelessWidget {
  final String name;
  final String category;
  final String area;

  const DetailTitle({
    super.key,
    required this.name,
    required this.category,
    required this.area,
  });

  @override
  Widget build(BuildContext context) {
    // The area can be missing in the API
    final info = area.isEmpty ? category : '$category, $area';

    return Column(
      children: [
        Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(info, style: const TextStyle(fontSize: 16, color: Colors.grey)),
      ],
    );
  }
}
