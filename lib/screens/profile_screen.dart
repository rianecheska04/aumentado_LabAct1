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
 bool isLiked = false;
 @override
 Widget build(BuildContext context) {
   return DefaultTabController(
     length: 3,
     child: Scaffold(
       body: SafeArea(
         child: Column(
           children: [
             // COVER PHOTO AND PROFILE PICTURE
             SizedBox(
               height: 195,
               width: double.infinity,
               child: Stack(
                 clipBehavior: Clip.none,
                 children: [
                   // Cover Photo
                   SizedBox(
                     height: 155,
                     width: double.infinity,
                     child: Image.asset(
                       'assets/images/cover_photo.jpeg',
                       fit: BoxFit.cover,
                       errorBuilder: (context, error, stackTrace) {
                         return Container(
                           color: Colors.deepOrange.shade100,
                           child: const Icon(
                             Icons.image,
                             size: 50,
                           ),
                         );
                       },
                     ),
                   ),
                   // Profile Picture
                   Positioned(
                     left: 16,
                     bottom: 0,
                     child: Container(
                       padding: const EdgeInsets.all(4),
                       decoration: const BoxDecoration(
                         color: Colors.white,
                         shape: BoxShape.circle,
                       ),
                       child: const CircleAvatar(
                         radius: 42,
                         backgroundImage: AssetImage(
                           'assets/images/profile.png',
                         ),
                       ),
                     ),
                   ),
                 ],
               ),
             ),
             // PROFILE INFORMATION
             Padding(
               padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   // NAME
                   const Text(
                     'Riane Cheska',
                     style: TextStyle(
                       fontSize: 22,
                       fontWeight: FontWeight.bold,
                     ),
                   ),
                   const SizedBox(height: 8),
                   // FOLLOWERS AND FOLLOWING
                   const Row(
                     children: [
                       Text(
                         '120 Followers',
                         style: TextStyle(
                           fontWeight: FontWeight.bold,
                         ),
                       ),
                       SizedBox(width: 12),
                       Text(
                         '•',
                         style: TextStyle(color: Colors.grey),
                       ),
                       SizedBox(width: 12),
                       Text(
                         '250 Following',
                         style: TextStyle(
                           fontWeight: FontWeight.bold,
                         ),
                       ),
                     ],
                   ),
                   const SizedBox(height: 10),
                   // PERSONAL DETAILS
                   const Row(
                     children: [
                       Icon(
                         Icons.school,
                         size: 16,
                         color: Colors.grey,
                       ),
                       SizedBox(width: 6),
                       Text(
                         'Student',
                         style: TextStyle(color: Colors.grey),
                       ),
                     ],
                   ),
                   const SizedBox(height: 4),
                   const Row(
                     children: [
                       Icon(
                         Icons.location_on,
                         size: 16,
                         color: Colors.grey,
                       ),
                       SizedBox(width: 6),
                       Text(
                         'Lives in Philippines',
                         style: TextStyle(color: Colors.grey),
                       ),
                     ],
                   ),
                   const SizedBox(height: 5),
                   const Text(
                     'Enjoying life and making memories.',
                     style: TextStyle(fontSize: 13),
                   ),
                   const SizedBox(height: 14),
                   // FOLLOW AND MESSAGE BUTTONS
                   Row(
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
                 ],
               ),
             ),
             // PROFILE TABS
             const TabBar(
               labelColor: Colors.deepOrange,
               unselectedLabelColor: Colors.grey,
               indicatorColor: Colors.deepOrange,
               tabs: [
                 Tab(text: 'Posts'),
                 Tab(text: 'About'),
                 Tab(text: 'Photos'),
               ],
             ),
             // TAB CONTENT
             Expanded(
               child: TabBarView(
                 children: [
                   // POSTS TAB
                   ListView(
                     padding: const EdgeInsets.all(12),
                     children: [
                       NewsFeedCard(
                         authorName: 'Riane Cheska',
                         date: 'November 30',
                         text: 'Good night, guys!',
                         likes: 250,
                         isLiked: isLiked,
                         avatarAsset: 'assets/images/profile.png',
                         onLike: () {
                           setState(() {
                             isLiked = !isLiked;
                           });
                         },
                       ),
                     ],
                   ),
                   // ABOUT TAB
                   ListView(
                     padding: const EdgeInsets.all(16),
                     children: const [
                       Text(
                         'About Me',
                         style: TextStyle(
                           fontSize: 20,
                           fontWeight: FontWeight.bold,
                         ),
                       ),
                       SizedBox(height: 12),
                       ListTile(
                         leading: Icon(Icons.school),
                         title: Text('Student'),
                       ),
                       ListTile(
                         leading: Icon(Icons.location_on),
                         title: Text('Lives in Philippines'),
                       ),
                       ListTile(
                         leading: Icon(Icons.favorite),
                         title: Text(
                           'Enjoying life and making memories.',
                         ),
                       ),
                     ],
                   ),
                   // PHOTOS TAB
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
           ],
         ),
       ),
     ),
   );
 }
}