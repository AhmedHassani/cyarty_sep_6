import "package:cyarty/api/network_manager.dart";
import "package:cyarty/pagination/pagination_model.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:infinite_scroll_pagination/infinite_scroll_pagination.dart";

typedef PageChanged<T extends Object> = Future<PaginationModel<T>> Function(
  int page,
);

class _PagingControllerHookCreator {
  const _PagingControllerHookCreator();

  PagingController<int, ItemType> call<ItemType extends Object>({
    int page = ApiClient.offset,
    int perPage = ApiClient.limit,
    required PageChanged<ItemType> listen,
    List<Object?>? keys,
  }) {
    return use(_PagingControllerHook<ItemType>(page, perPage, listen, keys));
  }
}

const usePagingController = _PagingControllerHookCreator();

class _PagingControllerHook<ItemType extends Object>
    extends Hook<PagingController<int, ItemType>> {
  const _PagingControllerHook(
    this.page,
    this.perPage,
    this.listen, [
    List<Object?>? keys,
  ]) : super(keys: keys);

  final int page;
  final int perPage;
  final PageChanged<ItemType> listen;

  @override
  _PagingControllerHookState<ItemType> createState() {
    return _PagingControllerHookState<ItemType>();
  }
}

class _PagingControllerHookState<ItemType extends Object> extends HookState<
    PagingController<int, ItemType>, _PagingControllerHook<ItemType>> {
  late final _controller =
      PagingController<int, ItemType>(firstPageKey: hook.page)
        ..listen(callback: hook.listen, perPage: hook.perPage);

  @override
  PagingController<int, ItemType> build(BuildContext context) => _controller;

  @override
  void dispose() => _controller.dispose();

  @override
  String get debugLabel => "usePagingController";
}

extension PagingControllerX<ItemType extends Object>
    on PagingController<int, ItemType> {
  void listen({
    required PageChanged<ItemType> callback,
    required int perPage,
  }) {
    addPageRequestListener((int pageKey) async {
      try {
        final page = await callback(pageKey);

        final isLastPage = page.data.length < perPage;
        if (isLastPage) {
          appendLastPage(page.data);
        } else {
          final nextPageKey = pageKey + 1;
          appendPage(page.data, nextPageKey);
        }
      } catch (e) {
        error = e;
      }
    });
  }
}
