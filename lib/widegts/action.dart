import 'package:flutter/material.dart';
import 'package:scroll/models/imagefeel.dart';

class ActionBar extends StatelessWidget {
  final ImageFeedItem item;
  final bool liked;

  const ActionBar({super.key, required this.item, required this.liked});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _icon(
          liked ? Icons.favorite : Icons.favorite_border,
          liked ? Colors.red : Colors.white,
          item.likes,
        ),
        const SizedBox(height: 20),
        _icon(Icons.comment, Colors.white, item.comments),
        const SizedBox(height: 20),
        _icon(Icons.share, Colors.white, item.shares),
      ],
    );
  }

  Widget _icon(IconData icon, Color color, int count) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 4),
        Text(
          _format(count),
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }

  String _format(int value) {
    if (value >= 1000) return "${(value / 1000).toStringAsFixed(1)}K";
    return value.toString();
  }
}
