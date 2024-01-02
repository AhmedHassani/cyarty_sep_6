import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/posts/post_repository.dart';
import "package:hooks_riverpod/hooks_riverpod.dart";

import "post_list_tile.dart";

@RoutePage()
class MyPostsPage extends HookConsumerWidget {
  const MyPostsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authentication = ref.watch(authenticationProvider);

    final pagingController = usePagingController<PostModel>(
      listen: (page) => ref.read(postsRepositoryProvider).getCurrentUserPosts(
            page: page,
            perPage: ApiClient.perPage,
            filterBy: null,
            filterValue: null,
          ),
    );
    return Scaffold(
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
                    print(
                      "${authentication?.id} "
                      "${item.user.id} "
                      "${authentication?.id == item.user.id}",
                    );
                    return PostListTile(
                      post: item,
                      currentUserPost: authentication?.id == item.user.id,
                      refresh: pagingController.refresh,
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
