import "package:get/instance_manager.dart";

import "posts_controller.dart";

class MyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostsController());
  }
}
