import 'package:flutter/material.dart';
import 'package:live_broadcasting_app/screens/tabs_screen/profile_screens/followers_screen.dart';
import 'package:live_broadcasting_app/screens/tabs_screen/profile_screens/following_screen.dart';
import 'package:live_broadcasting_app/widgets/buildStatItem.dart';
import 'package:live_broadcasting_app/widgets/gradient_button.dart';
import 'package:live_broadcasting_app/widgets/row_profile_social.dart';
import 'package:live_broadcasting_app/widgets/text_with_underline.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const imageUrls = [
      'https://shineblog.shineads.in/wp-content/uploads/2024/05/1.webp',
      'https://mathpracs.com/wp-content/uploads/2024/11/MATHPRACS-IMGS-1.webp',
      'https://horizontrade.info/wp-content/uploads/2024/08/pexels-nanadua11-3586249.jpg',
    ];
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        AuthTextWithUnderline(text: 'Username', width: 150),
                      ],
                    ),
                    SizedBox(height: size.height * 0.05),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(200),
                      child: Image.network(
                        'https://www.mauicardiovascularsymposium.com/wp-content/uploads/2019/08/dummy-profile-pic-300x300.png',
                        height: 140,
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                    Text(
                      'Username',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: size.height * 0.01),
                    Text(
                      'It not easy without taking one word with life,',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    SizedBox(height: size.height * 0.01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RowProfileSocial(
                          imagePath: 'assets/icons/twitter.png',
                          name: 'aspirelive',
                        ),
                        RowProfileSocial(
                          imagePath: 'assets/icons/instagram.png',
                          name: 'aspirelive',
                        ),
                        RowProfileSocial(
                          imagePath: 'assets/icons/linkedin.png',
                          name: 'aspirelive',
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.02),
                    GradientButton(
                      text: 'Edit Profile',
                      onPressed: () {},
                      gradient: LinearGradient(
                        colors: [
                          const Color.fromARGB(255, 110, 110, 110),
                          const Color.fromARGB(255, 229, 229, 229),
                          const Color.fromARGB(255, 110, 110, 110),
                        ],
                      ),
                    ),
                    SizedBox(height: size.height * 0.04),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildStatItem(
                          "assets/icons/profile_button.png",
                          "0",
                          "Posts",
                          () {},
                        ),
                        buildStatItem(
                          "assets/icons/followers_icon.png",
                          "1",
                          "Followers",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FollowersScreen(),
                              ),
                            );
                          },
                        ),
                        buildStatItem(
                          "assets/icons/following_icon.png",
                          "20",
                          "Following",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FollowingScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.01),
              Divider(thickness: 0.5),
              SizedBox(height: size.height * 0.02),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children:
                    imageUrls.map((url) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          url,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
