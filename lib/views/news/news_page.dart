import "package:cyarty/config/constant.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/news_model.dart";
import "package:cyarty/pagination/pagination.dart";
import "package:cyarty/pagination/pagination_model.dart";
import "package:cyarty/repository/news_repository.dart";
import "package:cyarty/views/chat/chat_page.dart";
import "package:cyarty/views/comment/comments_page.dart";
import "package:cyarty/widgets/drawer.dart";
import "package:cyarty/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:get/get.dart";
import "package:infinite_scroll_pagination/infinite_scroll_pagination.dart";
import "package:useful_hook/useful_hook.dart";

class NewsPage extends HookWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pagingController = usePagingController<NewsModel>(
      listen: (page) async => PaginationModel(
        data: await NewsRepository.instance.getAll(
          offset: page,
          limit: NetworkClient.limit,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: const DefaultAppBar(),
      drawer: const Drawer(child: AppDrawer(active: "Home")),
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
              Get.to(() => CommentsPage(id: news.postId));
            default:
              Get.to(
                () => ChatPage(
                  recipientId: news.sender.id,
                  name: news.sender.name,
                ),
              );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ColumnPadded(
            gap: 6,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RowPadded(
                gap: 12,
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
