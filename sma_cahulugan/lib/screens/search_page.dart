import 'package:flutter/material.dart';
import '/screens/dash_board.dart';
import '/screens/home_page.dart';
import '/screens/notification_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

  bool isSearching = false;

  final List<String> exampleUsers = [
    "john_doe",
    "jane_smith",
    "cykol_admin",
    "flutter_dev",
    "ranzie_official",
    "mobile_legends",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            // 🔎 Search Bar
            Padding(
              padding: const EdgeInsets.all(15),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isSearching = true;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 10),
                      Text(
                        "Search",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 🔥 If Searching → Show Example Names
            if (isSearching)
              Expanded(
                child: ListView.builder(
                  itemCount: exampleUsers.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey[300],
                      ),
                      title: Text(exampleUsers[index]),
                      subtitle: const Text("Example User"),
                      onTap: () {},
                    );
                  },
                ),
              ),

            // 🔥 If NOT Searching → Show Grid
            if (!isSearching)
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(2),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                  ),
                  itemCount: 30,
                  itemBuilder: (context, index) {
                    return Container(
                      color: Colors.grey[300],
                    );
                  },
                ),
              ),
          ],
        ),
      ),

      // 🔹 Bottom Navigation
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

            // profile page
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