import 'package:cyarty/views/news/news.dart';
import 'package:cyarty/views/posts/add_post.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../config/constant.dart';
import '../../config/functions.dart';

class TapsPage extends StatefulWidget {
  const TapsPage({super.key});

  @override
  State<TapsPage> createState() => _TapsPageState();
}

class _TapsPageState extends State<TapsPage> {
  Box tokenBox = Get.find<Box>(tag: tokenTag);

  Box users = Get.find<Box>(tag: userTag);
  int active = 0;
  List<Widget> pages = [
    const PostsPage(),
    const NewsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[active],
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff004ABC),
        onPressed: () {
          tokenBox.get(tokenTag, defaultValue: null) == null
              ? showDialogUser()
              : Get.offAll(() => const AddPost());
        },
        child: const Icon(
          Icons.add,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: active,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.black,
        onTap: (value) {
          setState(() {
            active = value;
          });
        },
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.house), label: 'HOME'),
          BottomNavigationBarItem(
              icon: Icon(
                FontAwesomeIcons.bell,
              ),
              label: 'HOME'),
        ],
      ),
    );
  }
}
