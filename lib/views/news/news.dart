import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/news_controller.dart";
import "package:cyarty/views/chat/chat.dart";
import "package:cyarty/views/comment/comments.dart";
import "package:cyarty/views/widgets/custom_drawer.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";

import "package:get/get.dart";
import "package:intl/intl.dart";

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final newsController = Get.put<NewsController>(NewsController());

    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const Drawer(
        child: CustomDrawer(
          active: "Home",
        ), // Populate the Drawer in the next step.
      ),
      body: Obx(
        () => newsController.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(
                  color: secondaryColor,
                ),
              )
            : SingleChildScrollView(
                child: SafeArea(
                  child: SizedBox(
                    width: size.width,
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const TopBar(),
                          const SizedBox.square(dimension: 10),
                          SizedBox(
                            width: size.width,
                            child: ListView.builder(
                              itemCount: newsController.news.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    if (newsController.news[index].type ==
                                        "comment") {
                                      Get.offAll(
                                        () => CommentsPage(
                                          id: newsController
                                              .news[index].postId!,
                                        ),
                                      );
                                    } else {
                                      Get.to(
                                        () => ChatScreen(
                                          recipientId: newsController
                                              .news[index].sender!.id!,
                                          name: newsController
                                              .news[index].sender!.name!,
                                        ),
                                      );
                                    }
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 6,
                                    ),
                                    padding: const EdgeInsets.all(2),
                                    child: Material(
                                      elevation: 1,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox.square(dimension: 6),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  newsController
                                                      .news[index].title!,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: secondaryColor,
                                                  ),
                                                ),
                                                Text(
                                                  outputFormat.format(
                                                    DateTime.parse(
                                                      newsController.news[index]
                                                          .createdAt!,
                                                    ),
                                                  ),
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            child: Text(
                                              newsController
                                                  .news[index].content!,
                                              maxLines: 2,
                                              overflow: TextOverflow.fade,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
