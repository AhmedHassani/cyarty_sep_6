import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/my_post_controller.dart";
import "package:cyarty/controller/posts_controller.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/chat/chat_page.dart";
import "package:cyarty/views/comment/comments_page.dart";
import "package:cyarty/views/comment/post_details_page.dart";
import "package:cyarty/views/posts/component/posts_category.dart";
import "package:flutter_swiper_plus/flutter_swiper_plus.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

class PostsPage extends HookWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final postsController = Get.put(PostsController());

    final controller = useTextEditingController();
    final category = useState(CategoryType.all);

    final pagingController = usePagingController<PostModel>(
      listen: (page) async => PaginationModel(
        data: await PostsRepository2.instance.getAll(
          offset: page,
          limit: NetworkClient.limit,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.home),
      body: RefreshIndicator(
        onRefresh: () async => pagingController.refresh(),
        child: ColumnPadded(
          crossAxisAlignment: CrossAxisAlignment.start,
          gap: 8,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: PostSearchField(
                controller: controller,
                onSearchPressed: () {
                  postsController.searchPost(controller.text);
                },
                onClearPressed: () {
                  postsController.clearSearch();
                  controller.text = "";
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                context.l10n.services,
                style: const TextStyle(fontSize: 12),
              ),
            ),
            CategoryPicker(
              value: category.value,
              onChanged: category.update,
            ),
            Expanded(
              child: PagedListView<int, PostModel>.separated(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                pagingController: pagingController,
                separatorBuilder: (BuildContext context, int index) {
                  return const SizedBox.square(dimension: 16);
                },
                builderDelegate: defaultPagedChildBuilderDelegate(
                  context,
                  itemBuilder: (context, item, index) {
                    return PostListTile1(post: item);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PostListTile1 extends HookConsumerWidget {
  const PostListTile1({
    super.key,
    required this.post,
    this.currentUserPost = false,
  });

  final PostModel post;
  final bool currentUserPost;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = post.images;
    final price = post.price;

    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.all(0),
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Get.to(() => PostDetailsPage(post: post));
        },
        child: ColumnPadded(
          gap: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 10,
              ),
              child: Column(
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
                                        ? post.user.name.toUpperCase()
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
                ],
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
                                colorFilter: ColorFilter.mode(
                                  Colors.black.withOpacity(0.1),
                                  BlendMode.darken,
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
                              colorFilter: ColorFilter.mode(
                                Colors.black.withOpacity(0.1),
                                BlendMode.darken,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                if (price != null)
                  Container(
                    margin: const EdgeInsets.all(8.0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Text(
                      "${priceFormatter.format(price)} \$",
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.green,
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    margin: const EdgeInsets.all(16.0),
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      border: Border.all(
                        color: colorScheme.outline,
                        width: 1,
                      ),
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(16.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const SizedBox.square(dimension: 4),
                        InkResponse(
                          onTap: () {
                            Get.offAll(
                              () => CommentsPage(
                                id: post.id,
                              ),
                            );
                          },
                          child: const Icon(
                            FontAwesomeIcons.solidMessage,
                          ),
                        ),
                        Container(
                          height: 24,
                          width: 2,
                          color: colorScheme.outline,
                        ),
                        InkResponse(
                          onTap: () {
                            ifAuthenticated(
                              ref: ref,
                              authenticated: (authentication) {
                                final phone = post.user.phone;
                                if (phone != null) {
                                  launchPhoneCall(phone);
                                }
                              },
                              orElse: () {},
                            );
                          },
                          child: const Icon(
                            FontAwesomeIcons.phone,
                          ),
                        ),
                        Container(
                          height: 24,
                          width: 2,
                          color: colorScheme.outline,
                        ),
                        InkResponse(
                          onTap: () {
                            ifAuthenticated(
                              ref: ref,
                              authenticated: (authentication) {
                                return Get.to(
                                  () => ChatPage(
                                    recipientId: post.user.id,
                                    name: post.user.name,
                                  ),
                                );
                              },
                              orElse: () {},
                            );
                          },
                          child: const Icon(
                            FontAwesomeIcons.solidCommentDots,
                          ),
                        ),
                        const SizedBox.square(dimension: 4),
                      ],
                    ),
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

class PostSearchField extends StatelessWidget {
  const PostSearchField({
    super.key,
    required this.controller,
    required this.onClearPressed,
    required this.onSearchPressed,
  });

  final TextEditingController controller;
  final VoidCallback onClearPressed;
  final VoidCallback onSearchPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      borderSide: const BorderSide(width: 0, color: Colors.transparent),
      borderRadius: BorderRadius.circular(16),
    );

    return RowPadded(
      gap: 12,
      children: [
        Expanded(
          child: SizedBox(
            height: 48,
            child: ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, child) {
                return TextFormField(
                  textAlignVertical: TextAlignVertical.center,
                  controller: controller,
                  style: TextStyle(fontSize: 12, color: colorScheme.onSurface),
                  decoration: InputDecoration(
                    hintText: context.l10n.search,
                    alignLabelWithHint: true,
                    hintStyle: TextStyle(
                      fontSize: 12,
                      color: colorScheme.onSurface,
                    ),
                    filled: true,
                    fillColor: colorScheme.surface,
                    border: border,
                    enabledBorder: border,
                    errorBorder: border,
                    focusedBorder: border,
                    disabledBorder: border,
                    prefixIcon: Icon(
                      size: 12,
                      FontAwesomeIcons.magnifyingGlass,
                      color: colorScheme.onSurface,
                    ),
                    suffixIcon: value.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: onClearPressed,
                            icon: const Icon(
                              size: 12,
                              FontAwesomeIcons.xmark,
                            ),
                          ),
                  ),
                );
              },
            ),
          ),
        ),
        InkWell(
          onTap: onSearchPressed,
          child: Container(
            width: 64,
            height: 48,
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              FontAwesomeIcons.magnifyingGlass,
              size: 12,
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
