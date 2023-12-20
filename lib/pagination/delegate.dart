import "package:cyarty/common_lib.dart";

PagedChildBuilderDelegate<ItemType> defaultPagedChildBuilderDelegate<ItemType>(
  BuildContext context, {
  WidgetBuilder? noItemsFoundIndicatorBuilder,
  required ItemWidgetBuilder<ItemType> itemBuilder,
}) {
  return PagedChildBuilderDelegate<ItemType>(
    animateTransitions: true,
    newPageProgressIndicatorBuilder: (context) {
      return Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.secondary,
        ),
      );
    },
    firstPageProgressIndicatorBuilder: (context) {
      return Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.secondary,
        ),
      );
    },
    noItemsFoundIndicatorBuilder: noItemsFoundIndicatorBuilder ??
        (context) {
          return Center(
            child: Text(
              context.l10n.noItemsFoundIndicatorBuilderMessage,
            ),
          );
        },
    noMoreItemsIndicatorBuilder: null,
    firstPageErrorIndicatorBuilder: (context) {
      return Center(
        child: Text(
          context.l10n.firstPageErrorIndicatorBuilderMessage,
        ),
      );
    },
    newPageErrorIndicatorBuilder: (context) {
      return Center(
        child: Text(
          context.l10n.newPageErrorIndicatorBuilderMessage,
        ),
      );
    },
    itemBuilder: itemBuilder,
  );
}
