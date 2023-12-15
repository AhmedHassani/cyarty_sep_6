import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/user.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "login_request.freezed.dart";
part "login_request.g.dart";

@freezed
class LoginRequest with _$LoginRequest {
  @jsonSerializable
  const factory LoginRequest({
    required String phone,
    required String password,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
class LoginResponse with _$LoginResponse {
  @jsonSerializable
  factory LoginResponse() = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

data(Map<String, dynamic> map) {
  final user = User.fromMap(map);
  if (User.fromMap(map).type == "vendor") {
    // users.put(
    //   "user",
    //   UserResult(
    //     id: user.id!,
    //     name: user.name!,
    //     type: user.type!,
    //     phone: user.phone!,
    //     token: user.token!,
    //     serviceType: user.serviceType == null ? "" : user.serviceType!.name,
    //     serviceID: user.service?["id"],
    //   ),
    // );
  } else {
    // users.put(
    //   "user",
    //   UserResult(
    //     id: user.id!,
    //     name: user.name!,
    //     type: user.type!,
    //     phone: user.phone!,
    //     token: user.token!,
    //     serviceType: "",
    //   ),
    // );
  }
}


// final users = Get.find<Box>(tag: userTag);
//           user.value = User.fromMap(r.data["data"]);
//           tokenBox.put(tokenTag, user.value.token);
//           tokenBox.put(idTag, user.value.id);
//           tokenBox.put(typeTag, user.value.type);
          
//           if (User.fromMap(r.data["data"]).type == "vendor") {
//             users.put(
//               "user",
//               UserResult(
//                 id: User.fromMap(r.data["data"]).id!,
//                 name: User.fromMap(r.data["data"]).name!,
//                 type: User.fromMap(r.data["data"]).type!,
//                 phone: User.fromMap(r.data["data"]).phone!,
//                 token: User.fromMap(r.data["data"]).token!,
//                 serviceType: User.fromMap(r.data["data"]).serviceType == null
//                     ? ""
//                     : User.fromMap(r.data["data"]).serviceType!.name,
//                 serviceID: User.fromMap(r.data["data"]).service?["id"],
//               ),
//             );
//           } else {
//             users.put(
//               "user",
//               UserResult(
//                 id: User.fromMap(r.data["data"]).id!,
//                 name: User.fromMap(r.data["data"]).name!,
//                 type: User.fromMap(r.data["data"]).type!,
//                 phone: User.fromMap(r.data["data"]).phone!,
//                 token: User.fromMap(r.data["data"]).token!,
//                 serviceType: "",
//               ),
//             );
//           }

//           PostsController postsController = PostsController();
//           Get.put<PostsController>(postsController);
//           NewsController newsController = NewsController();
//           Get.put<NewsController>(newsController);

//           initializeController.fetchUserProfileById(user.value.id!);

//           print(user.value);

//           if (user.value.type == "customer") {
//             await _firebaseMessaging.getToken().then((value) async {
//               await loginRepository.updateToken(value!);
//             });
//             Get.offAll(() => const TapsPage());
//           } else if (user.value.service != null) {
//             await _firebaseMessaging.getToken().then((value) async {
//               await loginRepository.updateToken(value!);
//             });

//             print(user.value.service);
//             Get.offAll(() => const TapsPage());
//           } else {
//             await _firebaseMessaging.getToken().then((value) async {
//               await loginRepository.updateToken(value!);
//             });
//             // ProfilePage
//             Get.offAll(
//               () => const ProfilePage(),
//             );
//           }
        
      