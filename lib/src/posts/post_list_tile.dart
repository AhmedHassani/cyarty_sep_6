import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/comments/post_details_page.dart';
import "package:cyarty/src/posts/posts.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:flutter_swiper_plus/flutter_swiper_plus.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

class PostListTile extends HookConsumerWidget {
  const PostListTile({
    super.key,
    required this.post,
    required this.currentUserPost,
    required this.refresh,
  });

  final PostModel post;
  final bool currentUserPost;
  final VoidCallback refresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final images = post.images;
    final price = post.price;

    final state = useAsyncSnapshot();

    return Card(
      elevation: 0,
      margin: const EdgeInsets.all(0),
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          context.router.push(PostDetailsRoute(post: post));
        },
        child: ColumnSeparated(
          separatorBuilder: (_) => const Gap(12),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8.0,
              ),
              child: ColumnSeparated(
                separatorBuilder: (_) => const Gap(12),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // if (state.value.isLoading) const LinearProgressIndicator(),
                  RowSeparated(
                    separatorBuilder: (_) => const Gap(12),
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
                                  ? post.user.name
                                  : post.service!.name,
                              style: TextStyle(
                                fontSize: 14,
                                color: colorScheme.onSurface,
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
                      if (currentUserPost)
                        IconButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              showDragHandle: true,
                              builder: (context) {
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ListTile(
                                      title: Text(l10n.deletePost),
                                      leading: const Icon(
                                        FontAwesomeIcons.trashCan,
                                        size: 18,
                                      ),
                                      onTap: () async {
                                        EasyLoading.show();
                                        await state(
                                          ref
                                              .read(postsRepositoryProvider)
                                              .deletePost(post.id),
                                        );

                                        EasyLoading.dismiss();

                                        context.router.popForced();
                                        state.value.whenOrNull(
                                          data: (data) {
                                            showSuccessMessage(
                                              context: context,
                                              message:
                                                  l10n.postDeletedSuccessfully,
                                            );
                                            refresh();
                                          },
                                          error: (error, stackTrace) {
                                            castDioException(
                                              error: error,
                                              stackTrace: stackTrace,
                                              apiError: (response) {
                                                showErrorMessage(
                                                  context: context,
                                                  message: response.userMessage,
                                                );
                                              },
                                              orElse: () {
                                                showErrorMessage(
                                                  context: context,
                                                  message:
                                                      l10n.defaultErrorMessage,
                                                );
                                              },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    ListTile(
                                      title: Text(l10n.cancel),
                                      onTap: () {
                                        context.router.popForced();
                                      },
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.adaptive.more, size: 18),
                        ),
                    ],
                  ),
                  Wrap(
                    spacing: 4.0,
                    runSpacing: 4.0,
                    children: [
                      DataChip(
                        labelText: post.map(
                          forSale: (value) => l10n.carsForSale,
                          forRental: (value) => l10n.carsForRental,
                          sparePart: (value) => l10n.spareParts,
                          other: (value) {
                            final name = post.serviceType.name;
                            if (name == "Road Assistance") {
                              return l10n.roadAssistance;
                            } else if (name == "Workshops") {
                              return l10n.workshops;
                            } else {
                              return name;
                            }
                          },
                        ),
                        style: TextStyle(
                          fontSize: 10,
                          color: colorScheme.secondary,
                        ),
                      ),
                      if (post.address != null)
                        DataChip(
                          labelText: post.address!,
                          icon: FontAwesomeIcons.locationDot,
                          style: TextStyle(
                            fontSize: 10,
                            color: colorScheme.secondary,
                          ),
                        ),
                      if (post.phoneNumber != null)
                        DataChip(
                          labelText: PhoneNumber.fromLocalIraq(
                            post.phoneNumber!,
                          ),
                          textDirection: TextDirection.ltr,
                          icon: FontAwesomeIcons.phone,
                          style: TextStyle(
                            fontSize: 10,
                            color: colorScheme.secondary,
                          ),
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
                                  ApiClient.getFullImageURL(
                                    images.first.imagePath,
                                  ),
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
                                ApiClient.getFullImageURL(
                                  images[index].imagePath,
                                ),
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
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: DataChip(
                      labelText: "${priceFormatter.format(price)} \$",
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
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              checkAuthentication(
                                ref: ref,
                                authenticated: (value) {
                                  context.router.push(
                                    CommentsRoute(id: post.id),
                                  );
                                },
                                notAuthenticated: () {
                                  showAuthenticationDialog(context: context);
                                },
                              );
                            },
                            child: const Icon(
                              FontAwesomeIcons.solidMessage,
                            ),
                          ),
                        ),
                        Container(
                          height: 24,
                          width: 2,
                          color: colorScheme.outline,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: currentUserPost
                                ? null
                                : () {
                                    checkAuthentication(
                                      ref: ref,
                                      authenticated: (authentication) {
                                        final phone = post.user.phone;
                                        if (phone != null) {
                                          launchPhoneCall(phone);
                                        }
                                      },
                                      notAuthenticated: () {
                                        showAuthenticationDialog(
                                          context: context,
                                        );
                                      },
                                    );
                                  },
                            child: Icon(
                              FontAwesomeIcons.phone,
                              color: currentUserPost
                                  ? colorScheme.onSurfaceVariant
                                  : colorScheme.onSurface,
                            ),
                          ),
                        ),
                        Container(
                          height: 24,
                          width: 2,
                          color: colorScheme.outline,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: currentUserPost
                                ? null
                                : () {
                                    checkAuthentication(
                                      ref: ref,
                                      authenticated: (authentication) {
                                        return context.router.push(
                                          ChatRoute(
                                            recipientId: post.user.id,
                                            name: post.user.name,
                                          ),
                                        );
                                      },
                                      notAuthenticated: () {
                                        showAuthenticationDialog(
                                          context: context,
                                        );
                                      },
                                    );
                                  },
                            child: Icon(
                              FontAwesomeIcons.solidCommentDots,
                              color: currentUserPost
                                  ? colorScheme.onSurfaceVariant
                                  : colorScheme.onSurface,
                            ),
                          ),
                        ),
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

class SearchField extends StatelessWidget {
  const SearchField({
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

    return RowSeparated(
      separatorBuilder: (_) => const Gap(12),
      children: [
        Expanded(
          child: ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, child) {
              return TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 12.0,
                  ),
                  labelText: context.l10n.search,
                  prefixIcon: const Icon(
                    size: 12,
                    FontAwesomeIcons.magnifyingGlass,
                  ),
                  border: border,
                  enabledBorder: border,
                  focusedBorder: border,
                  errorBorder: border,
                  disabledBorder: border,
                  focusedErrorBorder: border,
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
