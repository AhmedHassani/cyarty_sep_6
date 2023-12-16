import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/my_post_controller.dart";
import "package:cyarty/controller/posts_controller.dart";
import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:cyarty/pagination/pagination.dart";
import "package:cyarty/pagination/pagination_model.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/comment/comments.dart";
import "package:cyarty/views/comment/post_comment.dart";
import "package:cyarty/views/posts/authentication_guard.dart";
import "package:cyarty/views/posts/component/posts_category.dart";
import "package:cyarty/views/posts/component/search_component.dart";
import "package:cyarty/views/widgets/custom_drawer.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:flutter_swiper_plus/flutter_swiper_plus.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:infinite_scroll_pagination/infinite_scroll_pagination.dart";
import "package:useful_hook/useful_hook.dart";

class PostsPage extends HookWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final postsController = Get.put(PostsController());

    final controller = useTextEditingController();
    final category = useState(PostsCategory.all);

    final pagingController = usePagingController<PostModel>(
      listen: (page) async {
        final result = await PostsRepository2.instance.getAll(page, 10);
        print(result);
        return PaginationModel(data: result);
      },
    );

    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      appBar: const DefaultAppBar(),
      drawer: const Drawer(child: CustomDrawer(active: "Home")),
      body: RefreshIndicator(
        onRefresh: () async => pagingController.refresh(),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: ColumnPadded(
            crossAxisAlignment: CrossAxisAlignment.start,
            gap: 12,
            children: [
              PostSearchField(
                controller: controller,
                onSearchPressed: () {
                  postsController.searchPost(controller.text);
                },
                onClearPressed: () {
                  postsController.clearSearch();
                  controller.text = "";
                },
              ),
              Text(
                context.l10n.services,
                style: const TextStyle(fontSize: 12),
              ),
              PostsCategoryPicker(
                value: category.value,
                onChanged: category.update,
              ),
              Expanded(
                child: PagedListView<int, PostModel>.separated(
                  pagingController: pagingController,
                  builderDelegate: defaultPagedChildBuilderDelegate(
                    context,
                    itemBuilder: (context, item, index) {
                      return PostListTile1(post: item);
                    },
                  ),
                  separatorBuilder: (BuildContext context, int index) {
                    return const SizedBox.square(dimension: 16);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PostListTile1 extends StatelessWidget {
  const PostListTile1({
    super.key,
    required this.post,
    this.currentUserPost = false,
  });
  final PostModel post;
  final bool currentUserPost;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.sizeOf(context);
    final images = post.images;
    final price = post.price;

    return Card(
      elevation: 0,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => Get.to(() => PostComment(post: post)),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 10,
          ),
          child: ColumnPadded(
            gap: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: RowPadded(
                      gap: 12,
                      children: [
                        Assets.images.user.image(
                          height: 38,
                          width: 38,
                          fit: BoxFit.cover,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post.service == null
                                    ? post.user!.name.toUpperCase()
                                    : post.service!.name.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 14,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                post.postedAgo,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      InkResponse(
                        onTap: () {
                          if (currentUserPost) {
                            showAdaptiveActionSheet(
                              context: context,
                              title: Text(context.l10n.myPosts),
                              androidBorderRadius: 30,
                              actions: [
                                BottomSheetAction(
                                  title: Text(
                                    context.l10n.deletePost,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  onPressed: (context) {
                                    final c = Get.put(MyPostsController());
                                    c.deletePost(context, post.id);
                                  },
                                ),
                              ],
                              cancelAction: CancelAction(
                                title: Text(context.l10n.cancel),
                              ),
                            );
                          }
                        },
                        child: Icon(Icons.adaptive.more, size: 20),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffEFF3F8),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          post.serviceType.name,
                          style: TextStyle(
                            fontSize: 8,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                post.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1 / 1,
                    child: Visibility(
                      visible: images.length > 1,
                      replacement: images.isEmpty
                          ? const SizedBox.shrink()
                          : Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: CachedNetworkImageProvider(
                                    getFullImageURL(images.first.imagePath),
                                  ),
                                ),
                              ),
                            ),
                      child: Swiper(
                        layout: SwiperLayout.DEFAULT,
                        itemCount: images.length,
                        physics: const BouncingScrollPhysics(),
                        autoplay: false,
                        loop: true,
                        index: 2,
                        control: SwiperControl(key: Key(post.id.toString())),
                        itemBuilder: (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: CachedNetworkImageProvider(
                                  getFullImageURL(images[index].imagePath),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  if (price != null)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          height: size.height * 0.035,
                          width: price.length * size.width * 0.022,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(
                              16.0,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "${priceFormatter.format(double.parse(price))} \$",
                            style: TextStyle(
                              fontSize: size.height * 0.012,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    bottom: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: size.height * 0.04,
                          width: size.width * 0.8,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(16.0),
                              bottomRight: Radius.circular(16.0),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const SizedBox.square(dimension: 5),
                                InkWell(
                                  onTap: () {
                                    Get.offAll(
                                      () => CommentsPage(
                                        id: post.id,
                                      ),
                                    );
                                  },
                                  child: Icon(
                                    FontAwesomeIcons.solidMessage,
                                    color: const Color(0xff252B32),
                                    size: size.height * 0.025,
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.all(6.0),
                                  child: VerticalDivider(
                                    color: Colors.black,
                                    thickness: 2,
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    runIfAuthenticated(
                                      context: context,
                                      () => launchPhoneCall(post.user!.phone),
                                    );
                                  },
                                  child: Icon(
                                    FontAwesomeIcons.phone,
                                    size: size.height * 0.025,
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.all(6.0),
                                  child: VerticalDivider(
                                    color: Colors.black,
                                    thickness: 2,
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    // tokenBox.get(
                                    //           tokenTag,
                                    //           defaultValue: null,
                                    //         ) ==
                                    //         null
                                    //     ? showDialogUser()
                                    //     : Get.to(
                                    //         () => ChatScreen(
                                    //           recipientId: post.userId!,
                                    //           name: post.user!.name!,
                                    //         ),
                                    //       );
                                  },
                                  child: Icon(
                                    FontAwesomeIcons.solidCommentDots,
                                    color: const Color(0xff252B32),
                                    size: size.height * 0.025,
                                  ),
                                ),
                                const SizedBox.square(
                                  dimension: 5,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
