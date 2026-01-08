import 'package:flutter/material.dart';
import 'package:mental_health_app/pages/home_page.dart';
import 'package:mental_health_app/utility/my_container.dart';
import 'package:mental_health_app/utility/my_list_tile.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade800,
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              icon: Icon(Icons.home),
            ),
            label: 'H O M E',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'A B O U T',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'S E T T I N G S',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 25.0, right: 25, top: 25),
              child: Column(
                children: [
                  // name and notification
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // name
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello Rizeh",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                          Text(
                            "7 Sept 2025",
                            style: TextStyle(color: Colors.grey.shade300),
                          ),
                        ],
                      ),
                      // notification
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.lightBlue.shade800,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: EdgeInsets.all(12),
                        child: Icon(
                          Icons.notifications,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),

                  // search bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.shade800,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.all(15),
                    child: Row(
                      children: [
                        // search icon
                        Icon(
                          Icons.search_rounded,
                          size: 32,
                          color: Colors.white,
                        ),
                        SizedBox(width: 5),
                        // search text
                        Text(
                          "Search",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Category",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                        ),
                        Icon(
                          Icons.more_horiz,
                          size: 24,
                          color: Colors.grey.shade800,
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        MyContainer(
                          text: "Relationship",
                          color: Colors.deepPurpleAccent,
                        ),
                        SizedBox(width: 10),
                        MyContainer(text: "Career", color: Colors.blueAccent),
                      ],
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        MyContainer(
                          text: "Education",
                          color: Colors.orangeAccent,
                        ),
                        SizedBox(width: 10),
                        MyContainer(text: "Other", color: Colors.redAccent),
                      ],
                    ),

                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Exercises",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                        ),
                        Icon(
                          Icons.more_horiz,
                          size: 24,
                          color: Colors.grey.shade800,
                        ),
                      ],
                    ),

                    // list tile
                    MyListTile(
                      title: "Speaking Skills",
                      subTitle: "18 Exercises",
                      icon: Icons.favorite,
                      color: Colors.redAccent,
                    ),
                    MyListTile(
                      title: "Reading Skills",
                      subTitle: "24 Exercises",
                      icon: Icons.person,
                      color: Colors.greenAccent,
                    ),
                    MyListTile(
                      title: "Writing Skills",
                      subTitle: "16 Exercises",
                      icon: Icons.bolt,
                      color: Colors.orangeAccent,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
