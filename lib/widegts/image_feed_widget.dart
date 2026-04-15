import 'package:flutter/material.dart';
import 'package:scroll/models/imagefeel.dart';
import 'package:scroll/widegts/action.dart';
import 'package:scroll/widegts/bottom.dart';


class ImageFeedPage extends StatefulWidget {
  final ImageFeedItem item;

  const ImageFeedPage({super.key, required this.item});

  @override
  State<ImageFeedPage> createState() => _ImageFeedPageState();
}

class _ImageFeedPageState extends State<ImageFeedPage>
    with SingleTickerProviderStateMixin {
  bool isLiked = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDoubleTap() {
    setState(() => isLiked = true);
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// IMAGE
        GestureDetector(
          onDoubleTap: _onDoubleTap,
          child: Positioned.fill(
            child: Image.network(
              widget.item.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),

        /// HEART ANIMATION
        Center(
          child: ScaleTransition(
            scale: Tween(begin: 0.8, end: 1.4).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOut),
            ),
            child: FadeTransition(
              opacity: Tween(begin: 1.0, end: 0.0).animate(_controller),
              child: const Icon(
                Icons.favorite,
                color: Colors.red,
                size: 100,
              ),
            ),
          ),
        ),

        /// RIGHT ACTION BAR
        Positioned(
          right: 12,
          bottom: 100,
          child: ActionBar(
            item: widget.item,
            liked: isLiked,
          ),
        ),

        /// BOTTOM INFO
        Positioned(
          left: 12,
          right: 90,
          bottom: 30,
          child: BottomInfo(item: widget.item),
        ),
      ],
    );
  }
}
