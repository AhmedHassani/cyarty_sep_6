import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/posts_controller.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

class PostsCategory extends StatelessWidget {
  const PostsCategory({
    super.key,
    required this.size,
    required this.c,
  });

  final Size size;
  final PostsController c;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height: size.height * 0.06,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: c.categories.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                c.setFilter(c.categories[index]);
              },
              child: Obx(
                () => Container(
                  margin: EdgeInsets.all(
                    size.height * 0.01,
                  ),
                  padding: EdgeInsets.all(
                    size.height * 0.008,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: c.filter.value == c.categories[index]
                        ? secondaryColor
                        : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    c.categories[index].tr,
                    style: TextStyle(
                      fontSize: size.height * 0.012,
                      color: c.filter.value == c.categories[index]
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
