import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/posts/post_repository.dart';
import "package:hooks_riverpod/hooks_riverpod.dart";

import "post_list_tile.dart";

@RoutePage()
class PostsPage extends HookConsumerWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authentication = ref.watch(authenticationProvider);

    final controller = useTextEditingController();
    final type = useState<CarPostType?>(null);

    final keyword = useState<String?>(null);
    final filterBy = useState<String?>(null);
    final filterValue = useState<String?>(null);

    final pagingController = usePagingController<PostModel>(
      listen: (page) => ref.read(postsRepositoryProvider).getAll(
            page: page,
            perPage: ApiClient.perPage,
            filterBy: filterBy.value,
            filterValue: filterValue.value,
            keyword: keyword.value,
          ),
    );

    const padding = EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0);

    return Scaffold(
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
                    keyword.value = controller.text;
                    pagingController.refresh();
                  },
                  onClearPressed: () {
                    keyword.value = null;
                    controller.clear();
                    pagingController.refresh();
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
              child: CarPostPicker(
                optional: true,
                value: type.value,
                onChanged: (value) {
                  type.value = value;
                  switch (value) {
                    case null:
                      filterBy.value = null;
                      filterValue.value = null;
                      break;
                    default:
                      filterBy.value = PostsFilters.serviceTypeId;
                      filterValue.value = type.value?.toJson().toString();
                      break;
                  }
                  pagingController.refresh();
                },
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
                    print(
                      "${authentication?.id}"
                      "${item.user.id}"
                      "${authentication?.id == item.user.id}",
                    );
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
