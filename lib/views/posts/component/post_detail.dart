import 'package:cyarty/model/response/post.dart';
import 'package:flutter/material.dart';

class PostDetail extends StatelessWidget {
  const PostDetail({
    Key? key,
    required this.post,
    required this.size,
  }) : super(key: key);

  final Post post;
  final Size size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        post.content!,
        maxLines: 2,
        style: TextStyle(
          fontSize: size.height * 0.014,
          color: Colors.grey.withOpacity(0.7),
        ),
      ),
    );
  }
}