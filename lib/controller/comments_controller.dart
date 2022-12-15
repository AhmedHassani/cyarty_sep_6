import 'package:cyarty/model/response/comments.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import 'package:cyarty/repository/comments_repository.dart';
import 'package:get/state_manager.dart';

class CommentsController extends GetxController {
  int postId;
  CommentsController({
    required this.postId,
  });

  RxList<Comment> comments = <Comment>[].obs;

  RxBool isLoading = true.obs;
  @override
  void onInit() {
    fetchComment();
    super.onInit();
  }

  fetchComment() async {
    final result = await commentsRepository.fetchItems(postId);
    comments.clear();
    result.fold((l) {
      isLoading.value = false;
      print(l);
    }, (r) {
      final result = r.data['data'];
      print(result.length);
      isLoading.value = false;

      for (var element in result) {
        comments.add(Comment.fromJson(element));
      }
    });
  }

  Future postComment(String comment) async {
    final result = await postRepository.postComment(comment, postId);

    result.fold((l) {
      print(l);
    }, (r) {
      fetchComment();
    });
  }
}
