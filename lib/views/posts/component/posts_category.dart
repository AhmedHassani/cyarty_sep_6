import 'package:cyarty/controller/posts_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PostsCategory extends StatelessWidget {
  const PostsCategory({
    Key? key,
    required this.size,
    required this.postsController,
  }) : super(key: key);

  final Size size;
  final PostsController postsController;

  @override
  Widget build(BuildContext context) {
    return Obx(() => SizedBox(
          height: size.height * 0.06,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount:
                postsController.categories.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                  onTap: () {
                    postsController.setFilter(
                        postsController
                            .categories[index]);
                  },
                  child: Obx(
                    () => Container(
                      margin: EdgeInsets.all(
                        size.height * 0.01,
                      ),
                      padding: EdgeInsets.all(
                        size.height * 0.013,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: postsController
                                    .filter.value ==
                                postsController
                                    .categories[index]
                            ? const Color(0xff004ABC)
                            : Colors.white,
                        borderRadius:
                            BorderRadius.circular(10),
                      ),
                      child: Text(
                        postsController
                            .categories[index],
                        style: TextStyle(
                            fontSize:
                                size.height * 0.013,
                            color: postsController
                                        .filter.value ==
                                    postsController
                                            .categories[
                                        index]
                                ? Colors.white
                                : Colors.black),
                      ),
                    ),
                  ));
            },
          ),
        ));
  }
}
