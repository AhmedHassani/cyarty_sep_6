import 'package:alice/alice.dart';
import 'package:cyarty/app.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'alice.g.dart';

@Riverpod(keepAlive: true)
Raw<Alice> alice(AliceRef ref) {
  return Alice(
    navigatorKey: navigatorKey,
    showNotification: true,
    showInspectorOnShake: true,
  );
}
