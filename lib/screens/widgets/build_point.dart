import 'package:flutter/material.dart';

class BuildPoint extends StatelessWidget {
  final String point;
  const BuildPoint({super.key, required this.point});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
       const Icon(Icons.circle_rounded, size: 12, color: Color(0xFF757575)),
        Text(
          point,
          softWrap: true,
          style: const TextStyle(color: Color(0xFF757575), fontSize: 12),
        ),
      ],
    );
  }
}

