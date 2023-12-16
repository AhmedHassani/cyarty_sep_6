import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

class MyPostsController extends GetxController {
  RxList<PostModel> posts = <PostModel>[].obs;
  RxInt offset = 0.obs;
  RxInt limit = 10.obs;

  RxBool loading = true.obs;
  Box users = Get.find<Box>(tag: userTag);
  @override
  void onInit() {
    fetchPost();
    super.onInit();
  }

  Future<void> fetchPost() async {
    final result = await postRepository.fetchMyPosts(offset.value, limit.value);
    result.fold((l) {
      loading.value = false;
    }, (r) {
      loading.value = false;
      final res = r.data["data"];

      if ((res as List).isNotEmpty) {
        for (var element in res) {
          posts.add(PostModel.fromJson(element));
        }
      }
    });
  }

  Future<void> deletePost(BuildContext context, int index) async {
    final userResult = users.get("user");

    final result = await postRepository.deleteMyPosts(userResult.id, index);
    result.fold((l) {
      print(l);
    }, (r) {
      print(r);

      posts.remove(posts.firstWhere((element) => element.id == index));
      Get.back();
      showSuccess(
        context: context,
        message: context.l10n.postDeletedSuccessfully,
      );
    });
  }
}
