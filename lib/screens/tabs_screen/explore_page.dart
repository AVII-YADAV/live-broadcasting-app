import 'package:flutter/material.dart';
import 'package:live_broadcasting_app/screens/tabs_screen/model/user_model.dart';
import 'package:live_broadcasting_app/screens/tabs_screen/widgets/post_Widget.dart';
import 'package:live_broadcasting_app/widgets/text_with_underline.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final PageController _pageController = PageController();
  int _selectedIndex = 0;

  void _onTabTap(int index) {
    setState(() {
      _selectedIndex = index;
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  final List<Post> posts = [
    Post(
      name: 'Rackel James',
      country: 'India',
      profileImage: 'https://randomuser.me/api/portraits/women/44.jpg',
      postImage: 'https://i.sstatic.net/3Eokz.png',
      hashtag: '#alone life',
      timeAgo: '2 days ago',
      shareCount: 0,
    ),
    Post(
      name: 'Micale Johans',
      country: 'India',
      profileImage: 'https://randomuser.me/api/portraits/men/32.jpg',
      postImage:
          'https://miro.medium.com/v2/resize:fit:1400/0*E0u_E6QKx8TYjzNN.jpg',
      hashtag: '#enjoy with life partner',
      timeAgo: '3 days ago',
      shareCount: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Set background for better contrast
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AuthTextWithUnderline(text: 'Aspire Space', width: 190),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.logout,
                      size: 32,
                      color: Color(0xFFD8C58F),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Explore Tab
                GestureDetector(
                  onTap: () => _onTabTap(0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration:
                        _selectedIndex == 0
                            ? BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFb39c63), Color(0xFFd4c190)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            )
                            : null,
                    child: Text(
                      'Explore',
                      style: TextStyle(
                        color:
                            _selectedIndex == 0 ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                // Following Tab
                GestureDetector(
                  onTap: () => _onTabTap(1),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration:
                        _selectedIndex == 1
                            ? BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFb39c63), Color(0xFFd4c190)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            )
                            : null,
                    child: Text(
                      'Following',
                      style: TextStyle(
                        color:
                            _selectedIndex == 1 ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged:
                    (index) => setState(() => _selectedIndex = index),
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return PostWidget(post: post);
                    },
                  ),

                  ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return PostWidget(post: post);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
