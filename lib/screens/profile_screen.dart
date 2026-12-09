
import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;

  final List<Map<String, dynamic>> posts = [
    {
      'text': 'Good night, guys!',
      'date': 'November 30',
      'likes': 250,
      'isLiked': false,
    },
    {
      'text': 'Enjoying my day!',
      'date': 'December 1',
      'likes': 120,
      'isLiked': false,
    },
  ];

  void likePost(int index) {
    setState(() {
      posts[index]['isLiked'] = !posts[index]['isLiked'];
      posts[index]['likes'] += posts[index]['isLiked'] ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(
                      height: 150,
                      width: double.infinity,
                      child: Image.asset(
                        'assets/images/cover_photo.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.deepPurple.shade200,
                            child: const Icon(
                              Icons.image,
                              size: 50,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -45),
                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 48,
                            backgroundImage:
                                AssetImage('assets/images/profile.png'),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Riane Cheska',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              _ProfileStat(
                                number: '10',
                                label: 'Posts',
                              ),
                              SizedBox(width: 35),
                              _ProfileStat(
                                number: '250',
                                label: 'Following',
                              ),
                              SizedBox(width: 35),
                              _ProfileStat(
                                number: '120',
                                label: 'Followers',
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomButton(
                                    text: isFollowing
                                        ? 'Following'
                                        : 'Follow',
                                    onPressed: () {
                                      setState(() {
                                        isFollowing = !isFollowing;
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: CustomButton(
                                    text: 'Message',
                                    color: Colors.grey,
                                    onPressed: () {},
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  const TabBar(
                    labelColor: Colors.blue,
                    unselectedLabelColor: Colors.grey,
                    tabs: [
                      Tab(text: 'Posts'),
                      Tab(text: 'About'),
                      Tab(text: 'Photos'),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return NewsFeedCard(
                    authorName: 'Riane Cheska',
                    date: posts[index]['date'],
                    text: posts[index]['text'],
                    likes: posts[index]['likes'],
                    isLiked: posts[index]['isLiked'],
                    avatarAsset: 'assets/images/profile.png',
                    onLike: () => likePost(index),
                  );
                },
              ),
              const SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About Me',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 15),
                    ListTile(
                      leading: Icon(Icons.school),
                      title: Text('Student'),
                    ),
                    ListTile(
                      leading: Icon(Icons.location_on),
                      title: Text('Philippines'),
                    ),
                    ListTile(
                      leading: Icon(Icons.info),
                      title: Text('Enjoying life and making memories.'),
                    ),
                  ],
                ),
              ),
              GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Image.asset(
                    'assets/images/profile.png',
                    fit: BoxFit.cover,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.number,
    required this.label,
  });

  final String number;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(label),
      ],
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  const _TabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) => false;
}
