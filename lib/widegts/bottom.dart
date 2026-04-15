import 'package:flutter/material.dart';
import 'package:scroll/models/imagefeel.dart';

class BottomInfo extends StatelessWidget {
  final ImageFeedItem item;

  const BottomInfo({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.username,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          item.caption,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
