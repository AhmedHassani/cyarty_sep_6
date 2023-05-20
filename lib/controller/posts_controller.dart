import 'package:cyarty/config/constant.dart';
import 'package:cyarty/model/response/post.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:unique_identifier/unique_identifier.dart';

class PostsController extends GetxController {
  RxList<Post> posts = <Post>[].obs;
  RxList<Post> filteredposts = <Post>[].obs;

  RxString keyword = ''.obs;

  RxList<String> categories = [
    'All',
    'Cars For Sale',
    'Cars Rental',
    'Road Assistance',
    'Spare parts',
    'Workshops'
  ].obs;
  RxString filter = 'All'.obs;

  RxInt offset = 0.obs;
  RxInt limit = 10.obs;

  RxBool loading = true.obs;
  RxBool loadeMore = false.obs;
  RxBool stopFetch = false.obs;

  ScrollController scrollController = ScrollController();

  RxBool searchClose = true.obs;

  @override
  void onInit() {
    fetchPost();
    scrollController.addListener(() {
      if (scrollController.position.maxScrollExtent ==
          scrollController.offset) {
        //the bottom of the scrollbar is reached
        //adding more widgets
        offset.value += 10;
        if (keyword.value.isEmpty) {
          fetchPost();
        } else {
          searchMorePost();
        }
      }
    });
    ever(filter, filterServices);

    super.onInit();
  }

  filterServices(String m) {
    switch (m) {
      case "All":
        posts.value = filteredposts;
        break;
      default:
        posts.value = filteredposts;
        posts.value = posts.where((p0) => p0.serviceType!.name == m).toList();
    }
  }

  fetchPost() async {
    final result = await postRepository.fetchPosts(offset.value, limit.value);
    result.fold((l) {
      print(l);
      loading.value = false;
      loadeMore.value = false;
    }, (r) {
      print(r);
      loading.value = false;
      loadeMore.value = false;
      final res = r.data['data'];

      if ((res as List).isEmpty) {
        stopFetch.value = true;
      }

      if (!stopFetch.value) {
        if ((res).isNotEmpty) {
          for (var element in res) {
            posts.add(Post.fromJson(element));
            filteredposts.add(Post.fromJson(element));
          }
        }
      }
    });
  }

  searchPost(String content) async {
    searchClose.value = false;
    offset.value = 0;
    limit.value = 8;
    posts.clear();
    Get.defaultDialog(
        title: '',
        content: Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          alignment: Alignment.center,
          child: const CircularProgressIndicator(
            color: secondaryColor,
          ),
        ));
    final result = await postRepository.fetchSearchPosts(
        content, offset.value, limit.value);
    result.fold((l) {
      Get.back();
      print(l);
      loading.value = false;
      loadeMore.value = false;
    }, (r) {
      Get.back();
      loading.value = false;
      loadeMore.value = false;
      final res = r.data['data'];

      if ((res as List).isNotEmpty) {
        for (var element in res) {
          posts.add(Post.fromJson(element));
          filteredposts.add(Post.fromJson(element));
        }
      }
    });
  }

  searchAllPost() async {
    offset.value = 0;
    limit.value = 8;
    posts.clear();
    Get.defaultDialog(
        title: '',
        content: Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          alignment: Alignment.center,
          child: const CircularProgressIndicator(
            color: secondaryColor,
          ),
        ));
    final result =
        await postRepository.fetchSearchPosts('', offset.value, limit.value);
    result.fold((l) {
      Get.back();
      print(l);
      loading.value = false;
      loadeMore.value = false;
    }, (r) {
      Get.back();
      loading.value = false;
      loadeMore.value = false;
      final res = r.data['data'];

      if ((res as List).isNotEmpty) {
        for (var element in res) {
          posts.add(Post.fromJson(element));
          filteredposts.add(Post.fromJson(element));
        }
      }
    });
  }

  searchMorePost() async {
    final result = await postRepository.fetchSearchPosts(
        keyword.value, offset.value, limit.value);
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
        if ((res).isNotEmpty) {
          for (var element in res) {
            posts.add(Post.fromJson(element));
            filteredposts.add(Post.fromJson(element));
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

  setFilter(String category) {
    filter.value = category;
  }

  clearSearch() {
    searchClose.value = true;
    searchAllPost();
  }
}
