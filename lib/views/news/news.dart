import 'package:cached_network_image/cached_network_image.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/news_controller.dart';
import 'package:cyarty/views/chat/chat.dart';
import 'package:cyarty/views/comment/comments.dart';
import 'package:cyarty/views/widgets/bottom.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class NewsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    NewsController newsController = Get.put<NewsController>(NewsController());

    final size = MediaQuery.of(context).size;
    var outputFormat = DateFormat(DateFormat.YEAR_MONTH_DAY);
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffE8ECF0),
      drawer: Drawer(
          child: CustomDrawer(
              active: "Home") // Populate the Drawer in the next step.
          ),
      body: Obx(() => newsController.isLoading.value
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
                          TopBar(),
                          const Gap(10),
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
                                              .news[index].post_id!,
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
                                          const Gap(6),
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
                                                      color: secondaryColor),
                                                ),
                                                Text(
                                                  outputFormat.format(
                                                      DateTime.parse(
                                                          newsController
                                                              .news[index]
                                                              .created_at!)),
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
                                                horizontal: 8, vertical: 4),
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
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        ]),
                  ),
                ),
              ),
            )),
    );
  }
}
