import 'package:flutter/material.dart';

class DetailInstructions extends StatelessWidget {
  final String instructions;

  const DetailInstructions({super.key, required this.instructions});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Instructions',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(instructions, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
