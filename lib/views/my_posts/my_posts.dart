import "package:cyarty/config/constant.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:cyarty/pagination/pagination.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/login/authentication_provider.dart";
import "package:cyarty/views/posts/post_list_tile.dart";
import "package:cyarty/widgets/drawer.dart";
import "package:cyarty/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:infinite_scroll_pagination/infinite_scroll_pagination.dart";
import "package:useful_hook/useful_hook.dart";

class MyPosts extends HookConsumerWidget {
  const MyPosts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authentication = ref.watch(authenticationProvider);

    final pagingController = usePagingController<PostModel>(
      listen: (page) async => PaginationModel(
        data: await PostsRepository2.instance.getCurrentUserPosts(
          offset: page,
          limit: NetworkClient.limit,
        ),
      ),
    );
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const AppDrawer(active: DrawerDestinations.myPosts),
      appBar: const DefaultAppBar(),
      body: RefreshIndicator(
        onRefresh: () async {
          pagingController.refresh();
        },
        child: ColumnPadded(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                    return PostListTile(
                      post: item,
                      currentUserPost: authentication?.id == item.user.id,
                    );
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
