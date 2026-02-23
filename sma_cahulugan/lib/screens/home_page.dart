import 'package:flutter/material.dart';
import '/screens/search_page.dart';
import '/screens/dash_board.dart';
import '/screens/notification_page.dart';



class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const List<Map<String, String>> stories = [
    {
      "image": "assets/images/stories_a.jpg", // path to your first story image
      "title": "Travel",                       // title for the first story
    },
    {
      "image": "assets/images/stories_b.jpg", // path to your second story image
      "title": "Gangsta!",                         // title for the second story
    },
    {
      "image": "assets/images/stories_c.jpg",
      "title": "Gojo Capy",
    },
    {
      "image": "assets/images/stories_d.jpg",
      "title": "Beachy",
    },
    {
      "image": "assets/images/stories_e.jpg",
      "title": "Just Me!",
    },
    {
      "image": "assets/images/stories_f.jpg",
      "title": "Grind",
    },
    {
      "image": "assets/images/stories_g.jpg",
      "title": "Cowpybara",
    },
    {
      "image": "assets/images/stories_h.jpg",
      "title": "Painting",
    },
  ];

  static const List<String> photos = [
    "assets/images/picture_a.jpg",
    "assets/images/picture_b.jpg",
    "assets/images/picture_c.jpg",
    "assets/images/picture_d.jpg",
    "assets/images/picture_e.jpg",
    "assets/images/picture_f.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // ===== HEADER SECTION =====
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [

                  // Background Image (Blank for now)
                  Container(
                    height: 220,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      image: const DecorationImage(
                        image: AssetImage("assets/images/mybg.jpg"),
                        fit: BoxFit.cover, // Important!
                      ),
                    ),
                  ),

                  // Profile Image
                  Positioned(
                    bottom: -50,
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: const CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage("assets/images/prof.jpg"),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 60),

              // ===== NAME & EMAIL =====
              const Text(
                "Capybara ",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "@urcapybara",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // ===== STORIES SECTION =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Stories",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "See All",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 125,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: ProfilePage.stories.length, // use the list length
                  itemBuilder: (context, index) {
                    final story = ProfilePage.stories[index]; // get current story
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: [
                          Container(
                            height: 100,
                            width: 75,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                image: AssetImage(story["image"]!), // get image from list
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            story["title"]!, // get title from list
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // ===== PHOTOS SECTION =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Photos",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "See All",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: ProfilePage.photos.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: AssetImage(ProfilePage.photos[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            //home
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashBoard(),
                  ),
                );
              },
              child: const Icon(Icons.home),
            ),
            //search
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SearchPage(),
                  ),
                );
              },
              child: const Icon(Icons.search),
            ),
            Icon(Icons.add_circle_outline),
            // NOTIFICATION
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationPage(),
                  ),
                );
              },
              child: const Icon(Icons.favorite_border),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfilePage(),
                  ),
                );
              },
              child: const CircleAvatar(
                radius: 14,
                backgroundImage: AssetImage("assets/images/prof.jpg"),
              ),
            ),
          ],
        ),
      ), //mark

    );
  }
}