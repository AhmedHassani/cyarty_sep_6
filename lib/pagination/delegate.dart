import "package:cyarty/l10n/l10n.dart";
import "package:flutter/material.dart";
import "package:infinite_scroll_pagination/infinite_scroll_pagination.dart";

PagedChildBuilderDelegate<ItemType> defaultPagedChildBuilderDelegate<ItemType>(
  BuildContext context, {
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
    noItemsFoundIndicatorBuilder: (context) {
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
