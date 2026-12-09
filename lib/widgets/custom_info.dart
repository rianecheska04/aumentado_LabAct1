
import 'package:flutter/material.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.description,
    required this.time,
    required this.avatarAsset,
  });

  final String name;
  final String description;
  final String time;
  final String avatarAsset;

  bool get isNetworkImage =>
      avatarAsset.startsWith('http://') ||
      avatarAsset.startsWith('https://');

  Widget get fallbackImage => const Icon(
        Icons.person,
        color: Colors.grey,
        size: 25,
      );

  @override
  Widget build(BuildContext context) {
    ImageProvider? imageProvider;

    if (avatarAsset.trim().isNotEmpty) {
      imageProvider = isNetworkImage
          ? NetworkImage(avatarAsset)
          : AssetImage(avatarAsset) as ImageProvider;
    }

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey.shade200,
        backgroundImage: imageProvider,
        onBackgroundImageError:
            imageProvider == null ? null : (exception, stackTrace) {},
        child: imageProvider == null ? fallbackImage : null,
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(description),
      trailing: Text(
        time,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 12,
        ),
      ),
    );
  }
}
