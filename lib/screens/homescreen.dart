import 'package:flutter/material.dart';
import 'package:scroll/models/imagefeel.dart';
import 'package:scroll/widegts/image_feed_widget.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: feedItems.length,
        itemBuilder: (context, index) {
          return ImageFeedPage(item: feedItems[index]);
        },
      ),
    );
  }
}
