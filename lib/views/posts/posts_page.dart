import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/posts_controller.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/login/authentication_provider.dart";
import "package:cyarty/views/posts/component/posts_category.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "post_list_tile.dart";

class PostsPage extends HookConsumerWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authentication = ref.watch(authenticationProvider);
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

    const padding = EdgeInsets.symmetric(
      vertical: 4.0,
      horizontal: 8.0,
    );
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.home),
      body: RefreshIndicator(
        onRefresh: () async => pagingController.refresh(),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: padding,
              sliver: SliverToBoxAdapter(
                child: SearchField(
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
            ),
            SliverPadding(
              padding: padding,
              sliver: SliverToBoxAdapter(
                child: Text(
                  context.l10n.services,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: CategoryPicker(
                value: category.value,
                onChanged: category.update,
              ),
            ),
            SliverPadding(
              padding: padding,
              sliver: PagedSliverList<int, PostModel>.separated(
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
