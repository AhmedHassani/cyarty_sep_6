import 'package:cached_network_image/cached_network_image.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/news_controller.dart';
import 'package:cyarty/views/news_detail/news_detail.dart';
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
      body: SingleChildScrollView(
        child: Obx(() => newsController.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(
                  color: secondaryColor,
                ),
              )
            : SafeArea(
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
                                    Get.to(
                                      () => NewsDetail(
                                        newsItem: newsController.news[index],
                                      ),
                                    );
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
                                          CachedNetworkImage(
                                            imageUrl: getImage(
                                              newsController.news[index].images!
                                                  .first.imagePath!,
                                            ),
                                          ),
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
                                                              .publishedAt!)),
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
              )),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff004ABC),
        onPressed: () {},
        child: const Icon(
          Icons.add,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottom(
        active: 1,
      ),
    );
  }
}
