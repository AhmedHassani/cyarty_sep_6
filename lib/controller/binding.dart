import 'package:cyarty/controller/comments_controller.dart';

import 'package:get/instance_manager.dart';

import 'posts_controller.dart';

class MyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostsController());
    Get.put(() => CommentsController(postId: 0));
    //Get.put(() => ChatController());
  }
}
