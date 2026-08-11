import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_design_ui/constants/user_list.dart';

class InstagramHomePage extends StatelessWidget {
  const InstagramHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: _buildAppBar,
      body: _buildBody(context),
      bottomNavigationBar: _buildBottomNavigationBar,
    );
  }

  AppBar get _buildAppBar {
    return AppBar(
      title: const Text("Instagram"),
      actions: const [
        Icon(Icons.favorite_border),
        SizedBox(width: 20),
        Icon(CupertinoIcons.paperplane),
        SizedBox(width: 10),
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    return ListView(
      children: [
        // Stories
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: stories.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 35,
                      child: CircleAvatar(
                        radius: 32,
                        backgroundImage:
                        NetworkImage(stories[index].profileUrl),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      stories[index].username,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const Divider(height: 1),

        // Post Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                      "https://i.pinimg.com/736x/20/9e/ed/209eed5db3da3b466cb4ac98a3cc91d9.jpg",
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "TaTaaaa",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_horiz),
              ),
            ],
          ),
        ),

        // Post Image
        Image.network(
          "https://i.pinimg.com/736x/b9/06/a9/b906a9ecac314bd27f9572d712ecddcc.jpg",
          fit: BoxFit.cover,
        ),

        // Action Buttons
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 15),
              Icon(CupertinoIcons.chat_bubble),
              SizedBox(width: 15),
              Icon(CupertinoIcons.paperplane),
            ],
          ),
        ),

        // Second Post
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                      "https://i.pinimg.com/736x/20/9e/ed/209eed5db3da3b466cb4ac98a3cc91d9.jpg",
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "TaTaaaa",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_horiz),
              ),
            ],
          ),
        ),

        Image.network(
          "https://i.pinimg.com/736x/b9/06/a9/b906a9ecac314bd27f9572d712ecddcc.jpg",
          fit: BoxFit.cover,
        ),

        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 15),
              Icon(CupertinoIcons.chat_bubble),
              SizedBox(width: 15),
              Icon(CupertinoIcons.paperplane),
            ],
          ),
        ),
      ],
    );
  }



  BottomNavigationBar get _buildBottomNavigationBar {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 0,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: "Search",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_box_outlined),
          label: "Add",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.video_collection_outlined),
          label: "Reels",
        ),
        BottomNavigationBarItem(
          icon: CircleAvatar(
            radius: 12,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/736x/20/9e/ed/209eed5db3da3b466cb4ac98a3cc91d9.jpg",
            ),
          ),
          label: "Profile",
        ),
      ],
    );
  }
}