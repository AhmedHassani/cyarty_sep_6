import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";

import 'count_down_controller.dart';

class _CountDownControllerHookCreator {
  const _CountDownControllerHookCreator();

  CountDownController call({
    required Duration duration,
  }) {
    return use(_CountDownControllerHook(duration));
  }
}

const useCountDownController = _CountDownControllerHookCreator();

class _CountDownControllerHook extends Hook<CountDownController> {
  const _CountDownControllerHook(this.duration);

  final Duration duration;

  @override
  _CountDownControllerHookState createState() {
    return _CountDownControllerHookState();
  }
}

class _CountDownControllerHookState
    extends HookState<CountDownController, _CountDownControllerHook> {
  late final _controller = CountDownController(duration: hook.duration);

  @override
  CountDownController build(BuildContext context) => _controller;

  @override
  void dispose() => _controller.dispose();

  @override
  String get debugLabel => "useCountDownController";
}
