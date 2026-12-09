
import 'package:flutter/material.dart';

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.isLiked,
    this.imageAsset,
    required this.avatarAsset,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final bool isLiked;
  final String? imageAsset;
  final String avatarAsset;
  final VoidCallback onLike;

  bool isNetworkImage(String? value) {
    return value != null &&
        (value.startsWith('http://') || value.startsWith('https://'));
  }

  Widget buildImage(String? value, {bool isAvatar = false}) {
    if (value == null || value.trim().isEmpty) {
      return fallbackImage(isAvatar);
    }

    if (isNetworkImage(value)) {
      return Image.network(
        value,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            fallbackImage(isAvatar),
      );
    }

    return Image.asset(
      value,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          fallbackImage(isAvatar),
    );
  }

  Widget fallbackImage(bool isAvatar) {
    return Container(
      color: Colors.grey.shade300,
      width: double.infinity,
      height: isAvatar ? 45 : 200,
      child: Icon(
        isAvatar ? Icons.person : Icons.image,
        color: Colors.grey.shade600,
        size: isAvatar ? 25 : 50,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  child: SizedBox(
                    width: 45,
                    height: 45,
                    child: buildImage(avatarAsset, isAvatar: true),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        authorName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        date,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(text),
            if (imageAsset != null && imageAsset!.trim().isNotEmpty) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 200,
                child: buildImage(imageAsset),
              ),
            ],
            const SizedBox(height: 10),
            Row(
              children: [
                IconButton(
                  onPressed: onLike,
                  icon: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    color: isLiked ? Colors.red : Colors.grey,
                  ),
                ),
                Text('$likes likes'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
