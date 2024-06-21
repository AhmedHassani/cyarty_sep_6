import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/news/news_repository.dart';
import 'package:cyarty/widgets/flex_separated.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

@RoutePage()
class NewsPage extends HookConsumerWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pagingController = usePagingController<NewsModel>(
      listen: (page) => ref
          .read(newsRepositoryProvider)
          .getAll(page: page, perPage: ApiClient.perPage),
    );

    return Scaffold(
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.home),
      body: RefreshIndicator(
        onRefresh: () async {
          pagingController.refresh();
        },
        child: PagedListView<int, NewsModel>.separated(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          pagingController: pagingController,
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox.square(dimension: 8.0);
          },
          builderDelegate: defaultPagedChildBuilderDelegate(
            context,
            itemBuilder: (context, item, index) {
              return NewsListTile(news: item);
            },
          ),
        ),
      ),
    );
  }
}

class NewsListTile extends StatelessWidget {
  const NewsListTile({
    super.key,
    required this.news,
  });

  final NewsModel news;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.all(0.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () {
          switch (news.type) {
            case NewsType.comment:
              final postId = news.postId;
              if (postId != null) {
                context.router.push(CommentsRoute(id: postId));
              }
            default:
              context.router.push(
                ChatRoute(
                  recipientId: news.sender.id,
                  name: news.sender.name,
                ),
              );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ColumnSeparated(
            separatorBuilder: (_) => const Gap(6),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RowSeparated(
                separatorBuilder: (_) => const Gap(12),
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      news.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: colorScheme.secondary,
                      ),
                    ),
                  ),
                  Text(
                    dateFormatYMD.format(news.createdAt),
                    style: TextStyle(
                      fontSize: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Text(
                news.content!,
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
      ),
    );
  }
}
