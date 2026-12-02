
import 'package:flutter/material.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<Map<String, String>> notifications = const [
    {
      'name': 'Justin',
      'avatar': 'assets/images/profile_1.png',
      'description': 'liked your post.',
      'time': '2 minutes ago',
    },
    {
      'name': 'Sophia',
      'avatar': 'assets/images/profile_sophia.png',
      'description': 'commented on your post.',
      'time': '5 minutes ago',
    },
    {
      'name': 'Daniel',
      'avatar': 'assets/images/profile_daniel.jpg',
      'description': 'mentioned you in a comment.',
      'time': '10 minutes ago',
    },
    {
      'name': 'Ashley',
      'avatar': 'assets/images/profile_ashley.jpg',
      'description': 'liked your post.',
      'time': '20 minutes ago',
    },
    {
      'name': 'Michael',
      'avatar': 'assets/images/profile_michael.jpg',
      'description': 'commented on your post.',
      'time': '30 minutes ago',
    },
    {
      'name': 'Emily',
      'avatar': 'assets/images/profile_emily.png',
      'description': 'liked your post.',
      'time': '1 hour ago',
    },
    {
      'name': 'Kevin',
      'avatar': 'assets/images/profile_kevin.jpg',
      'description': 'commented on your post.',
      'time': '2 hours ago',
    },
    {
      'name': 'Isabella',
      'avatar': 'assets/images/profile_isabella.jpg',
      'description': 'mentioned you in a comment.',
      'time': '3 hours ago',
    },
    {
      'name': 'Matthew',
      'avatar': 'assets/images/profile_matthew.jpg',
      'description': 'liked your post.',
      'time': '4 hours ago',
    },
    {
      'name': 'Justin',
      'avatar': 'assets/images/profile_1.png',
      'description': 'mentioned you in a post.',
      'time': '5 hours ago',
    },
    {
      'name': 'Sophia',
      'avatar': 'assets/images/profile_sophia.png',
      'description': 'liked your post.',
      'time': '6 hours ago',
    },
    {
      'name': 'Daniel',
      'avatar': 'assets/images/profile_daniel.jpg',
      'description': 'commented on your post.',
      'time': '7 hours ago',
    },
    {
      'name': 'Ashley',
      'avatar': 'assets/images/profile_ashley.jpg',
      'description': 'reacted to your post.',
      'time': '8 hours ago',
    },
    {
      'name': 'Michael',
      'avatar': 'assets/images/profile_michael.jpg',
      'description': 'liked your post.',
      'time': '9 hours ago',
    },
    {
      'name': 'Emily',
      'avatar': 'assets/images/profile_emily.png',
      'description': 'commented on your post.',
      'time': '10 hours ago',
    },
    {
      'name': 'Kevin',
      'avatar': 'assets/images/profile_kevin.jpg',
      'description': 'mentioned you in a comment.',
      'time': 'Yesterday',
    },
    {
      'name': 'Isabella',
      'avatar': 'assets/images/profile_isabella.jpg',
      'description': 'liked your post.',
      'time': 'Yesterday',
    },
    {
      'name': 'Matthew',
      'avatar': 'assets/images/profile_matthew.jpg',
      'description': 'commented on your post.',
      'time': 'Yesterday',
    },
    {
      'name': 'Justin',
      'avatar': 'assets/images/profile_1.png',
      'description': 'commented on your post.',
      'time': 'Yesterday',
    },
    {
      'name': 'Sophia',
      'avatar': 'assets/images/profile_sophia.png',
      'description': 'liked your post.',
      'time': 'Yesterday',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return NotificationWidget(
            name: notification['name']!,
            description: notification['description']!,
            time: notification['time']!,
            avatarAsset: notification['avatar']!,
          );
        },
      ),
    );
  }
}
