import 'package:cross_file/cross_file.dart';
import 'package:cyarty/common_lib.dart';
import 'package:cyarty/src/news/news.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'src/authentication/authentication.dart';
import 'src/chat/chat.dart';
import 'src/comments/comments.dart';
import 'src/error_page.dart';
import 'src/main_page.dart';
import 'src/posts/posts.dart';
import 'src/profile/profile.dart';
import 'src/rooms/rooms.dart';
import 'src/service/service.dart';
import 'src/settings/settings.dart';

part 'app_router.g.dart';
part 'app_router.gr.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
Raw<AppRouter> appRouter(AppRouterRef ref) {
  return AppRouter._(ref, navigatorKey: navigatorKey);
}

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  AppRouter._(this._ref, {required super.navigatorKey});

  // ignore: unused_field
  final AppRouterRef _ref;

  _AuthenticatedGuard get _authenticatedGuard {
    return _AuthenticatedGuard(_ref);
  }

  _NotAuthenticatedGuard get _notAuthenticatedGuard {
    return _NotAuthenticatedGuard(_ref);
  }

  @override
  List<AutoRoute> get routes {
    return [
      AutoRoute(
        initial: true,
        page: MainRoute.page,
        // guards: [_authenticatedGuard],
        children: [
          AutoRoute(
            initial: true,
            page: PostsRoute.page,
          ),
          AutoRoute(
            path: "news",
            page: NewsRoute.page,
          ),
        ],
      ),
      // post
      AutoRoute(
        page: CarForSalePostAddRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: CarsOfRentalPostAddRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: RoadAssistantPostAddRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: SparePartsPostAddRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: WorkshopPostAddRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: MyPostsRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: PostDetailsRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: PostAddRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: VendorCompleteProfileRoute.page,
        // guards: [_notAuthenticatedGuard],
      ),
      AutoRoute(
        page: PostsRoute.page,
        guards: [_authenticatedGuard],
      ),

      // error
      AutoRoute(
        page: ErrorRoute.page,
        guards: [_authenticatedGuard],
      ),

      // authentication
      AutoRoute(
        page: ForgotPasswordRoute.page,
        guards: [_notAuthenticatedGuard],
      ),
      AutoRoute(
        page: LoginRoute.page,
        guards: [_notAuthenticatedGuard],
      ),
      AutoRoute(
        page: VerifyRoute.page,
        guards: [_notAuthenticatedGuard],
      ),
      AutoRoute(
        page: ResetPasswordRoute.page,
        guards: [_notAuthenticatedGuard],
      ),
      AutoRoute(
        page: RegisterRoute.page,
        guards: [_notAuthenticatedGuard],
      ),

      // authentication
      AutoRoute(
        page: ProfileUpdateRoute.page,
        guards: [_authenticatedGuard],
      ),

      // chat
      AutoRoute(
        page: RoomsRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: CommentsRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: ChatRoute.page,
        guards: [_authenticatedGuard],
      ),

      // services
      AutoRoute(
        page: ServicesRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: ServiceDetailsRoute.page,
        guards: [_authenticatedGuard],
      ),

      // settings
      AutoRoute(
        page: SettingsRoute.page,
        guards: [_authenticatedGuard],
      ),
      AutoRoute(
        page: ImageFileRoute.page,
        guards: [_authenticatedGuard],
      ),
    ];
  }
}

class _AuthenticatedGuard extends AutoRouteGuard {
  _AuthenticatedGuard(this._ref);

  final AppRouterRef _ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_isNotAuthenticated(_ref)) {
      router.replace(const LoginRoute());
    } else {
      resolver.next(true);
    }
  }
}

class _NotAuthenticatedGuard extends AutoRouteGuard {
  _NotAuthenticatedGuard(this._ref);

  final AppRouterRef _ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_isNotAuthenticated(_ref)) {
      resolver.next(true);
    } else {
      router.replace(const MainRoute());
    }
  }
}

bool _isNotAuthenticated(Ref ref) {
  final token = ref.read(authenticationProvider);
  return token == null;
}
