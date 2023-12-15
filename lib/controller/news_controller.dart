import "package:cyarty/model/response/news_item.dart";
import "package:cyarty/repository/news_repository.dart";
import "package:get/get.dart";

class NewsController extends GetxController {
  RxInt offset = 0.obs;
  RxInt limit = 10.obs;
  RxList<NewsItem> news = <NewsItem>[].obs;
  RxBool isLoading = true.obs;
  @override
  void onInit() {
    super.onInit();
    fetchNews();
  }

  Future<void> fetchNews() async {
    final result = await newsRepository.fetchNews(offset.value, limit.value);
    result.fold((l) {
      isLoading.value = false;
      print("err");
    }, (r) {
      print(r.data);
      isLoading.value = false;
      final results = r.data["data"];
      if ((results as List).isNotEmpty) {
        // ignore: avoid_function_literals_in_foreach_calls
        results.forEach((element) {
          news.add(NewsItem.fromMap(element));
        });
      }
    });
  }
}
