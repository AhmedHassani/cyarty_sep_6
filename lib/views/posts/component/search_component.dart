import 'package:cyarty/controller/posts_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class PostSearchComponent extends StatelessWidget {
  const PostSearchComponent({
    Key? key,
    required this.size,
    required GlobalKey<State<StatefulWidget>> formKey,
    required TextEditingController searchEditingController,
    required OutlineInputBorder border,
    required this.postsController,
  })  : _formKey = formKey,
        _searchEditingController = searchEditingController,
        _border = border,
        super(key: key);

  final Size size;
  final GlobalKey<State<StatefulWidget>> _formKey;
  final TextEditingController _searchEditingController;
  final OutlineInputBorder _border;
  final PostsController postsController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.all(size.height * 0.012),
                child: SizedBox(
                  height: size.height * 0.05,
                  child: TextFormField(
                    textAlignVertical: TextAlignVertical.center,
                    controller: _searchEditingController,
                    decoration: InputDecoration(
                      border: _border,
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: _border,
                      errorBorder: _border,
                      focusedBorder: _border,
                      disabledBorder: _border,
                      hintText: 'Search'.tr,
                      alignLabelWithHint: true,
                      prefixIcon: Icon(
                        // ignore: deprecated_member_use
                        FontAwesomeIcons.search,
                        size: size.height * 0.02,
                      ),
                      suffixIcon: Obx(
                        () => postsController.searchClose.value
                            ? const SizedBox(
                                width: 0,
                                height: 0,
                              )
                            : IconButton(
                                onPressed: () {
                                  postsController.clearSearch();
                                  _searchEditingController.text = '';
                                },
                                icon: Icon(
                                  // ignore: deprecated_member_use
                                  FontAwesomeIcons.close,
                                  size: size.height * 0.02,
                                ),
                              ),
                      ),
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: size.height * 0.015,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                postsController.searchPost(_searchEditingController.text);

                print(_searchEditingController.text);
              },
              child: Container(
                height: size.height * 0.05,
                width: size.width * 0.006,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12)),
                child: Icon(
                  FontAwesomeIcons.search,
                  size: size.height * 0.02,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
