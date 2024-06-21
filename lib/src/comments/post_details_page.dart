import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter_swiper_plus/flutter_swiper_plus.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";

@RoutePage()
class PostDetailsPage extends HookConsumerWidget {
  const PostDetailsPage({
    super.key,
    required this.post,
  });

  final PostModel post;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final comment = useTextEditingController();
    final images = post.images;
    final price = post.price;

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final authentication = ref.watch(authenticationProvider);

    return Scaffold(
      appBar: const DefaultAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ColumnSeparated(
          separatorBuilder: (_) => const Gap(16),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
              ],
            ),
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 5 / 4,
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
                  Container(
                    margin: const EdgeInsets.all(8.0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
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
              ],
            ),
            Wrap(
              runSpacing: 4,
              spacing: 4,
              children: [
                DataChip(
                  labelText: post.serviceType.name,
                  style: TextStyle(
                    fontSize: 10,
                    color: colorScheme.secondary,
                  ),
                ),
                if (post.address != null)
                  DataChip(
                    labelText: post.address!,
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
                    style: TextStyle(
                      fontSize: 10,
                      color: colorScheme.secondary,
                    ),
                  ),
              ],
            ),
            Text(
              post.content,
              textAlign: TextAlign.justify,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 120,
        margin: const EdgeInsets.all(16.0),
        child: RowSeparated(
          separatorBuilder: (_) => const Gap(8),
          children: [
            Expanded(
              child: TextField(
                controller: comment,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12,
                ),
                readOnly: true,
                onTap: () {
                  checkAuthentication(
                    ref: ref,
                    authenticated: (authentication) {
                      context.router.push(CommentsRoute(id: post.id));
                    },
                    notAuthenticated: () {
                      showAuthenticationDialog(context: context);
                    },
                  );
                },
                decoration: InputDecoration(
                  labelText: l10n.leaveAComment,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 24.0,
                  ),
                ),
              ),
            ),
            if (post.user.id != authentication?.id) ...[
              InkResponse(
                onTap: () {
                  checkAuthentication(
                    ref: ref,
                    authenticated: (authentication) {
                      final phone = post.user.phone;
                      if (phone != null) {
                        launchPhoneCall(phone);
                      }
                    },
                    notAuthenticated: () {
                      showAuthenticationDialog(context: context);
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    size: 18,
                    Iconsax.call,
                    color: colorScheme.onSecondary,
                  ),
                ),
              ),
              InkResponse(
                onTap: () {
                  checkAuthentication(
                    ref: ref,
                    authenticated: (authentication) {
                      context.router.push(
                        ChatRoute(
                          recipientId: post.user.id,
                          name: post.user.name,
                        ),
                      );
                    },
                    notAuthenticated: () {
                      showAuthenticationDialog(context: context);
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    size: 18,
                    FontAwesomeIcons.solidCommentDots,
                    color: colorScheme.onSecondary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class DataChip extends StatelessWidget {
  const DataChip({
    super.key,
    required this.labelText,
    this.style,
    this.textDirection,
    this.icon,
  });

  final String labelText;

  final TextDirection? textDirection;

  final IconData? icon;

  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final textDirection = this.textDirection;

    final text = Text(
      labelText,
      style: style ??
          TextStyle(
            fontSize: 12,
            color: colorScheme.secondary,
          ),
    );
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14.0,
        vertical: 8.0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: colorScheme.surfaceVariant,
      ),
      child: RowSeparated(
        separatorBuilder: (_) => const Gap(16),
        mainAxisSize: MainAxisSize.min,
        children: [
          if (textDirection != null)
            Directionality(textDirection: textDirection, child: text)
          else
            text,
          if (icon != null)
            Icon(
              icon!,
              size: 12,
              color: colorScheme.secondary,
            ),
        ],
      ),
    );
  }
}
