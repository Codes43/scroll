class ImageFeedItem {
  final String username;
  final String caption;
  final String imageUrl;
  final int likes;
  final int comments;
  final int shares;

  ImageFeedItem({
    required this.username,
    required this.caption,
    required this.imageUrl,
    required this.likes,
    required this.comments,
    required this.shares,
  });
}

/// DEMO DATA
final List<ImageFeedItem> feedItems = [
  ImageFeedItem(
    username: "@albert",
    caption: "Flutter UI is 🔥",
    imageUrl: "https://picsum.photos/800/1400?1",
    likes: 12000,
    comments: 245,
    shares: 80,
  ),
  ImageFeedItem(
    username: "@flutterdev",
    caption: "Clean architecture ✨",
    imageUrl: "https://picsum.photos/800/1400?2",
    likes: 9800,
    comments: 190,
    shares: 65,
  ),
  ImageFeedItem(
    username: "@design",
    caption: "Minimal vibes 😎",
    imageUrl: "https://picsum.photos/800/1400?3",
    likes: 7600,
    comments: 110,
    shares: 40,
  ),
];
