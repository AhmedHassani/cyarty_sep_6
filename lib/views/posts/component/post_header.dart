import 'package:cyarty/config/constant.dart';
import 'package:cyarty/model/response/post.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PostUserHeader extends StatelessWidget {
  const PostUserHeader({
    Key? key,
    required this.size,
    required this.post,
  }) : super(key: key);

  final Size size;
  final Post post;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Padding(
        padding: EdgeInsets.all(size.height * 0.01),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: size.height * 0.04,
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: secondaryColor,
                    backgroundImage: const AssetImage(
                      'assets/images/user.png',
                    ),
                    radius: size.height * 0.02,
                  ),
                  Gap(size.height * 0.015),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.service == null
                            ? post.user!.name!.toUpperCase()
                            : post.service!.name!.toUpperCase(),
                        style: TextStyle(
                          fontSize: size.height * 0.015,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        post.postedAgo!,
                        style: TextStyle(
                          fontSize: size.height * 0.01,
                          color: Colors.grey.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Icon(
                  Icons.adaptive.more,
                  size: size.height * 0.025,
                ),
                Gap(
                  size.height * 0.002,
                ),
                Container(
                  height: size.height * 0.03,
                  width: post.serviceType!.name!.length * size.width * 0.02,
                  padding: const EdgeInsets.only(
                    right: 6,
                    left: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xffEFF3F8),
                    borderRadius: BorderRadius.circular(
                      15,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    post.serviceType!.name!,
                    style: TextStyle(
                        fontSize: size.height * 0.01, color: Color(0xff252B32)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
