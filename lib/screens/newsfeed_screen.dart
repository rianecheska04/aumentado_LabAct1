
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    required this.avatarAsset,
    this.isLiked = false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String avatarAsset;
  final String? imageAsset;
  bool isLiked;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    // Original post
    Post(
      authorName: 'Riane Cheska',
      date: 'November 30',
      text: 'Good night, guys!',
      likes: 250,
      avatarAsset: 'assets/images/profile.png',
      imageAsset: null,
    ),

    // Original classmate post
    Post(
      authorName: 'Justin',
      date: 'December 2',
      text: 'What a beautiful place!',
      likes: 200,
      avatarAsset: 'assets/images/profile_1.png',
      imageAsset: 'assets/images/post_image.png',
    ),

    Post(
      authorName: 'Sophia',
      date: 'December 1',
      text: 'Enjoying this beautiful day!',
      likes: 120,
      avatarAsset: 'assets/images/profile_sophia.png',
      imageAsset: null,
    ),

    Post(
      authorName: 'Daniel',
      date: 'November 29',
      text: 'Keep going and never give up!',
      likes: 85,
      avatarAsset: 'assets/images/profile_daniel.jpg',
      imageAsset: null,
    ),

    Post(
      authorName: 'Ashley',
      date: 'November 28',
      text: 'My little cutie pie!',
      likes: 150,
      avatarAsset: 'assets/images/profile_ashley.jpg',
      imageAsset: 'assets/images/post_ashley.jpg',
    ),

    Post(
      authorName: 'Michael',
      date: 'November 27',
      text: 'Have a wonderful day, everyone!',
      likes: 95,
      avatarAsset: 'assets/images/profile_michael.jpg',
      imageAsset: null,
    ),

    Post(
      authorName: 'Emily',
      date: 'November 26',
      text: 'Who wants to join me for a hike this weekend?',
      likes: 180,
      avatarAsset: 'assets/images/profile_emily.png',
      imageAsset: null,
    ),

    Post(
      authorName: 'Kevin',
      date: 'November 25',
      text: 'Lets ride everyone!',
      likes: 450,
      avatarAsset: 'assets/images/profile_kevin.jpg',
      imageAsset: 'assets/images/post_kevin.jpg',
    ),

    Post(
      authorName: 'Isabella',
      date: 'November 24',
      text: 'Stay positive and keep smiling!',
      likes: 210,
      avatarAsset: 'assets/images/profile_isabella.jpg',
      imageAsset: null,
    ),

    Post(
      authorName: 'Matthew',
      date: 'November 23',
      text: 'Another day, another opportunity!',
      likes: 110,
      avatarAsset: 'assets/images/profile_matthew.jpg',
      imageAsset: null,
    ),
  ];

  void _likePost(int index) {
    setState(() {
      if (_posts[index].isLiked) {
        _posts[index].likes--;
        _posts[index].isLiked = false;
      } else {
        _posts[index].likes++;
        _posts[index].isLiked = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];

        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          isLiked: post.isLiked,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
