import 'package:cyarty/config/constant.dart';
import 'package:cyarty/views/home/home.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:cyarty/views/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AuthController extends GetxController {
  Box tokenBox = Get.find<Box>(tag: TOKEN);

  Widget getFirst() {
    String type = tokenBox.get(TYPE, defaultValue: '') ?? '';
    return tokenBox.get(TOKEN, defaultValue: null) == null
        ? HomePage()
        : PostsPage();
  }

  logout() {
    tokenBox.put(TYPE, null);
    tokenBox.put(TOKEN, null);
    Get.offAll(() => HomePage());
  }
}
