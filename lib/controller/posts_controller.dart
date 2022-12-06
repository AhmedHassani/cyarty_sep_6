import 'package:cyarty/model/response/post.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PostsController extends GetxController {
  RxList<Post> posts = <Post>[].obs;
  RxInt offset = 0.obs;
  RxInt limit = 10.obs;

  RxBool loading = true.obs;
  RxBool loadeMore = false.obs;
  RxBool stopFetch = false.obs;

  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    fetchPost();
    scrollController.addListener(() {
      if (scrollController.position.maxScrollExtent ==
          scrollController.offset) {
        //the bottom of the scrollbar is reached
        //adding more widgets
        offset.value += 10;

        fetchPost();
      }
    });

    super.onInit();
  }

  fetchPost() async {
    final result = await postRepository.fetchPosts(offset.value, limit.value);
    result.fold((l) {
      print(l);
      loading.value = false;
      loadeMore.value = false;
    }, (r) {
      loading.value = false;
      loadeMore.value = false;
      final res = r.data['data'];

      if ((res as List).isEmpty) {
        stopFetch.value = true;
      }

      if (!stopFetch.value) {
        if ((res as List).isNotEmpty) {
          for (var element in res) {
            posts.add(Post.fromJson(element));
          }
        }
      }
    });
  }

  Future<bool> postComment(String comment, int index) async {
    final result = await postRepository.postComment(comment, index);

    result.fold((l) {
      print(l);
    }, (r) {
      print(r);
    });

    return result.isRight();
  }
}
