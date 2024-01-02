// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
  // ignore: unused_element
  _$AppRouter({super.navigatorKey});

  @override
  final Map<String, PageFactory> pagesMap = {
    CarForSalePostAddRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const CarForSalePostAddPage(),
      );
    },
    CarsOfRentalPostAddRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const CarsOfRentalPostAddPage(),
      );
    },
    ChatRoute.name: (routeData) {
      final args = routeData.argsAs<ChatRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ChatPage(
          key: args.key,
          recipientId: args.recipientId,
          name: args.name,
        ),
      );
    },
    CommentsRoute.name: (routeData) {
      final args = routeData.argsAs<CommentsRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: CommentsPage(
          key: args.key,
          id: args.id,
        ),
      );
    },
    ErrorRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const ErrorPage(),
      );
    },
    ForgotPasswordRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const ForgotPasswordPage(),
      );
    },
    ImageFileRoute.name: (routeData) {
      final args = routeData.argsAs<ImageFileRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ImageFilePage(
          key: args.key,
          file: args.file,
        ),
      );
    },
    LoginRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const LoginPage(),
      );
    },
    MainRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const MainPage(),
      );
    },
    MyPostsRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const MyPostsPage(),
      );
    },
    NewsRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const NewsPage(),
      );
    },
    PostAddRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const PostAddPage(),
      );
    },
    PostDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<PostDetailsRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: PostDetailsPage(
          key: args.key,
          post: args.post,
        ),
      );
    },
    PostsRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const PostsPage(),
      );
    },
    ProfileUpdateRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const ProfileUpdatePage(),
      );
    },
    RegisterRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const RegisterPage(),
      );
    },
    ResetPasswordRoute.name: (routeData) {
      final args = routeData.argsAs<ResetPasswordRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ResetPasswordPage(
          key: args.key,
          phone: args.phone,
          otp: args.otp,
        ),
      );
    },
    RoadAssistantPostAddRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const RoadAssistantPostAddPage(),
      );
    },
    RoomsRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const RoomsPage(),
      );
    },
    ServiceDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<ServiceDetailsRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ServiceDetailsPage(
          key: args.key,
          service: args.service,
        ),
      );
    },
    ServicesRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const ServicesPage(),
      );
    },
    SettingsRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SettingsPage(),
      );
    },
    SparePartsPostAddRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SparePartsPostAddPage(),
      );
    },
    VendorCompleteProfileRoute.name: (routeData) {
      final args = routeData.argsAs<VendorCompleteProfileRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: VendorCompleteProfilePage(
          key: args.key,
          authentication: args.authentication,
        ),
      );
    },
    VerifyRoute.name: (routeData) {
      final args = routeData.argsAs<VerifyRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: VerifyPage(
          key: args.key,
          phone: args.phone,
        ),
      );
    },
    WorkshopPostAddRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const WorkshopPostAddPage(),
      );
    },
  };
}

/// generated route for
/// [CarForSalePostAddPage]
class CarForSalePostAddRoute extends PageRouteInfo<void> {
  const CarForSalePostAddRoute({List<PageRouteInfo>? children})
      : super(
          CarForSalePostAddRoute.name,
          initialChildren: children,
        );

  static const String name = 'CarForSalePostAddRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [CarsOfRentalPostAddPage]
class CarsOfRentalPostAddRoute extends PageRouteInfo<void> {
  const CarsOfRentalPostAddRoute({List<PageRouteInfo>? children})
      : super(
          CarsOfRentalPostAddRoute.name,
          initialChildren: children,
        );

  static const String name = 'CarsOfRentalPostAddRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ChatPage]
class ChatRoute extends PageRouteInfo<ChatRouteArgs> {
  ChatRoute({
    Key? key,
    required int recipientId,
    required String name,
    List<PageRouteInfo>? children,
  }) : super(
          ChatRoute.name,
          args: ChatRouteArgs(
            key: key,
            recipientId: recipientId,
            name: name,
          ),
          initialChildren: children,
        );

  static const String name = 'ChatRoute';

  static const PageInfo<ChatRouteArgs> page = PageInfo<ChatRouteArgs>(name);
}

class ChatRouteArgs {
  const ChatRouteArgs({
    this.key,
    required this.recipientId,
    required this.name,
  });

  final Key? key;

  final int recipientId;

  final String name;

  @override
  String toString() {
    return 'ChatRouteArgs{key: $key, recipientId: $recipientId, name: $name}';
  }
}

/// generated route for
/// [CommentsPage]
class CommentsRoute extends PageRouteInfo<CommentsRouteArgs> {
  CommentsRoute({
    Key? key,
    required int id,
    List<PageRouteInfo>? children,
  }) : super(
          CommentsRoute.name,
          args: CommentsRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'CommentsRoute';

  static const PageInfo<CommentsRouteArgs> page =
      PageInfo<CommentsRouteArgs>(name);
}

class CommentsRouteArgs {
  const CommentsRouteArgs({
    this.key,
    required this.id,
  });

  final Key? key;

  final int id;

  @override
  String toString() {
    return 'CommentsRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [ErrorPage]
class ErrorRoute extends PageRouteInfo<void> {
  const ErrorRoute({List<PageRouteInfo>? children})
      : super(
          ErrorRoute.name,
          initialChildren: children,
        );

  static const String name = 'ErrorRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ForgotPasswordPage]
class ForgotPasswordRoute extends PageRouteInfo<void> {
  const ForgotPasswordRoute({List<PageRouteInfo>? children})
      : super(
          ForgotPasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ImageFilePage]
class ImageFileRoute extends PageRouteInfo<ImageFileRouteArgs> {
  ImageFileRoute({
    Key? key,
    required XFile file,
    List<PageRouteInfo>? children,
  }) : super(
          ImageFileRoute.name,
          args: ImageFileRouteArgs(
            key: key,
            file: file,
          ),
          initialChildren: children,
        );

  static const String name = 'ImageFileRoute';

  static const PageInfo<ImageFileRouteArgs> page =
      PageInfo<ImageFileRouteArgs>(name);
}

class ImageFileRouteArgs {
  const ImageFileRouteArgs({
    this.key,
    required this.file,
  });

  final Key? key;

  final XFile file;

  @override
  String toString() {
    return 'ImageFileRouteArgs{key: $key, file: $file}';
  }
}

/// generated route for
/// [LoginPage]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [MainPage]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
      : super(
          MainRoute.name,
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [MyPostsPage]
class MyPostsRoute extends PageRouteInfo<void> {
  const MyPostsRoute({List<PageRouteInfo>? children})
      : super(
          MyPostsRoute.name,
          initialChildren: children,
        );

  static const String name = 'MyPostsRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [NewsPage]
class NewsRoute extends PageRouteInfo<void> {
  const NewsRoute({List<PageRouteInfo>? children})
      : super(
          NewsRoute.name,
          initialChildren: children,
        );

  static const String name = 'NewsRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [PostAddPage]
class PostAddRoute extends PageRouteInfo<void> {
  const PostAddRoute({List<PageRouteInfo>? children})
      : super(
          PostAddRoute.name,
          initialChildren: children,
        );

  static const String name = 'PostAddRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [PostDetailsPage]
class PostDetailsRoute extends PageRouteInfo<PostDetailsRouteArgs> {
  PostDetailsRoute({
    Key? key,
    required PostModel post,
    List<PageRouteInfo>? children,
  }) : super(
          PostDetailsRoute.name,
          args: PostDetailsRouteArgs(
            key: key,
            post: post,
          ),
          initialChildren: children,
        );

  static const String name = 'PostDetailsRoute';

  static const PageInfo<PostDetailsRouteArgs> page =
      PageInfo<PostDetailsRouteArgs>(name);
}

class PostDetailsRouteArgs {
  const PostDetailsRouteArgs({
    this.key,
    required this.post,
  });

  final Key? key;

  final PostModel post;

  @override
  String toString() {
    return 'PostDetailsRouteArgs{key: $key, post: $post}';
  }
}

/// generated route for
/// [PostsPage]
class PostsRoute extends PageRouteInfo<void> {
  const PostsRoute({List<PageRouteInfo>? children})
      : super(
          PostsRoute.name,
          initialChildren: children,
        );

  static const String name = 'PostsRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ProfileUpdatePage]
class ProfileUpdateRoute extends PageRouteInfo<void> {
  const ProfileUpdateRoute({List<PageRouteInfo>? children})
      : super(
          ProfileUpdateRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileUpdateRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [RegisterPage]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
      : super(
          RegisterRoute.name,
          initialChildren: children,
        );

  static const String name = 'RegisterRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ResetPasswordPage]
class ResetPasswordRoute extends PageRouteInfo<ResetPasswordRouteArgs> {
  ResetPasswordRoute({
    Key? key,
    required String phone,
    required String otp,
    List<PageRouteInfo>? children,
  }) : super(
          ResetPasswordRoute.name,
          args: ResetPasswordRouteArgs(
            key: key,
            phone: phone,
            otp: otp,
          ),
          initialChildren: children,
        );

  static const String name = 'ResetPasswordRoute';

  static const PageInfo<ResetPasswordRouteArgs> page =
      PageInfo<ResetPasswordRouteArgs>(name);
}

class ResetPasswordRouteArgs {
  const ResetPasswordRouteArgs({
    this.key,
    required this.phone,
    required this.otp,
  });

  final Key? key;

  final String phone;

  final String otp;

  @override
  String toString() {
    return 'ResetPasswordRouteArgs{key: $key, phone: $phone, otp: $otp}';
  }
}

/// generated route for
/// [RoadAssistantPostAddPage]
class RoadAssistantPostAddRoute extends PageRouteInfo<void> {
  const RoadAssistantPostAddRoute({List<PageRouteInfo>? children})
      : super(
          RoadAssistantPostAddRoute.name,
          initialChildren: children,
        );

  static const String name = 'RoadAssistantPostAddRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [RoomsPage]
class RoomsRoute extends PageRouteInfo<void> {
  const RoomsRoute({List<PageRouteInfo>? children})
      : super(
          RoomsRoute.name,
          initialChildren: children,
        );

  static const String name = 'RoomsRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ServiceDetailsPage]
class ServiceDetailsRoute extends PageRouteInfo<ServiceDetailsRouteArgs> {
  ServiceDetailsRoute({
    Key? key,
    required ServiceDetailsModel service,
    List<PageRouteInfo>? children,
  }) : super(
          ServiceDetailsRoute.name,
          args: ServiceDetailsRouteArgs(
            key: key,
            service: service,
          ),
          initialChildren: children,
        );

  static const String name = 'ServiceDetailsRoute';

  static const PageInfo<ServiceDetailsRouteArgs> page =
      PageInfo<ServiceDetailsRouteArgs>(name);
}

class ServiceDetailsRouteArgs {
  const ServiceDetailsRouteArgs({
    this.key,
    required this.service,
  });

  final Key? key;

  final ServiceDetailsModel service;

  @override
  String toString() {
    return 'ServiceDetailsRouteArgs{key: $key, service: $service}';
  }
}

/// generated route for
/// [ServicesPage]
class ServicesRoute extends PageRouteInfo<void> {
  const ServicesRoute({List<PageRouteInfo>? children})
      : super(
          ServicesRoute.name,
          initialChildren: children,
        );

  static const String name = 'ServicesRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SettingsPage]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
      : super(
          SettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'SettingsRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SparePartsPostAddPage]
class SparePartsPostAddRoute extends PageRouteInfo<void> {
  const SparePartsPostAddRoute({List<PageRouteInfo>? children})
      : super(
          SparePartsPostAddRoute.name,
          initialChildren: children,
        );

  static const String name = 'SparePartsPostAddRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [VendorCompleteProfilePage]
class VendorCompleteProfileRoute
    extends PageRouteInfo<VendorCompleteProfileRouteArgs> {
  VendorCompleteProfileRoute({
    Key? key,
    required LoginResponse authentication,
    List<PageRouteInfo>? children,
  }) : super(
          VendorCompleteProfileRoute.name,
          args: VendorCompleteProfileRouteArgs(
            key: key,
            authentication: authentication,
          ),
          initialChildren: children,
        );

  static const String name = 'VendorCompleteProfileRoute';

  static const PageInfo<VendorCompleteProfileRouteArgs> page =
      PageInfo<VendorCompleteProfileRouteArgs>(name);
}

class VendorCompleteProfileRouteArgs {
  const VendorCompleteProfileRouteArgs({
    this.key,
    required this.authentication,
  });

  final Key? key;

  final LoginResponse authentication;

  @override
  String toString() {
    return 'VendorCompleteProfileRouteArgs{key: $key, authentication: $authentication}';
  }
}

/// generated route for
/// [VerifyPage]
class VerifyRoute extends PageRouteInfo<VerifyRouteArgs> {
  VerifyRoute({
    Key? key,
    required String phone,
    List<PageRouteInfo>? children,
  }) : super(
          VerifyRoute.name,
          args: VerifyRouteArgs(
            key: key,
            phone: phone,
          ),
          initialChildren: children,
        );

  static const String name = 'VerifyRoute';

  static const PageInfo<VerifyRouteArgs> page = PageInfo<VerifyRouteArgs>(name);
}

class VerifyRouteArgs {
  const VerifyRouteArgs({
    this.key,
    required this.phone,
  });

  final Key? key;

  final String phone;

  @override
  String toString() {
    return 'VerifyRouteArgs{key: $key, phone: $phone}';
  }
}

/// generated route for
/// [WorkshopPostAddPage]
class WorkshopPostAddRoute extends PageRouteInfo<void> {
  const WorkshopPostAddRoute({List<PageRouteInfo>? children})
      : super(
          WorkshopPostAddRoute.name,
          initialChildren: children,
        );

  static const String name = 'WorkshopPostAddRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}
