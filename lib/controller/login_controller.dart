import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/controller/news_controller.dart';
import 'package:cyarty/controller/posts_controller.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/database/user.dart';
import 'package:cyarty/model/request/login_request.dart';
import 'package:cyarty/model/request/new_password_request.dart';
import 'package:cyarty/model/request/verify_request.dart';
import 'package:cyarty/model/response/logged_user.dart';
import 'package:cyarty/model/response/user.dart';
import 'package:cyarty/repository/login_repository.dart';
import 'package:cyarty/repository/register_repository.dart';
import 'package:cyarty/views/login/login.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:cyarty/views/profile/profile.dart';
import 'package:cyarty/views/reset/reset.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:cyarty/views/verify/reverify.dart';
import 'package:cyarty/views/verify/verify.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:isar/isar.dart';

class LoginController extends GetxController {
  Rx<TextEditingController> phoneController = TextEditingController().obs;
  Rx<TextEditingController> phoneResetController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;
  Rx<TextEditingController> otpResetController = TextEditingController().obs;
  Rx<TextEditingController> newPasswordController = TextEditingController().obs;

  Rx<User> user = User().obs;

  RxBool isLoading = false.obs;

  Box tokenBox = Get.find<Box>(tag: TOKEN);
  InitializeController initializeController = InitializeController();

  RxString phone = ''.obs;
  FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  login() async {
    isLoading.value = true;
    print(phoneController.value.text);
    print(passwordController.value.text);

    String phone = phoneController.value.text;

    phone =
        phone.startsWith('0') ? phone.replaceFirst('0', '+964') : '+964$phone';
    print(phone);
    Get.defaultDialog(
      title: '',
      content: Center(child: const CircularProgressIndicator()),
    );

    print('cc $phone');
    print('cc ' + passwordController.value.text);
    final result = await loginRepository.login(
      LoginRequest(
        phone: phone,
        password: passwordController.value.text,
      ),
    );

    result.fold((l) {
      isLoading.value = false;

      Get.back();
      phoneController.value.clear();
      phoneResetController.value.clear();
      passwordController.value.clear();
      otpResetController.value.clear();

      l.errors.forEach((key, value) {
        print(value.first['error']);
        if (value.first['error'] == "Verify your account") {
          Get.offAll(
            () => RevirefyPage(
              phone: phone,
            ),
          );
        }
        Get.snackbar(
          'خطآ',
          value.first['error'],
          snackPosition: SnackPosition.BOTTOM,
        );
      });
    }, (r) async {
      phoneController.value.text = '';
      phoneResetController.value.clear();
      passwordController.value.clear();
      otpResetController.value.clear();
      await Network.initializeInterceptors().then((value) async {
        isLoading.value = false;
        Get.back();
        Box users = Get.find<Box>(tag: USER);
        user.value = User.fromMap(r.data['data']);
        tokenBox.put(TOKEN, user.value.token);
        tokenBox.put(ID, user.value.id);
        tokenBox.put(TYPE, user.value.type);
        if (User.fromMap(r.data['data']).type == "vendor") {
          users.put(
            'user',
            UserResult(
              id: User.fromMap(r.data['data']).id!,
              name: User.fromMap(r.data['data']).name!,
              type: User.fromMap(r.data['data']).type!,
              phone: User.fromMap(r.data['data']).phone!,
              token: User.fromMap(r.data['data']).token!,
              service_type: User.fromMap(r.data['data']).serviceType == null
                  ? ''
                  : User.fromMap(r.data['data']).serviceType!.name,
              service_id: User.fromMap(r.data['data']).service?['id'],
            ),
          );
        } else {
          users.put(
            'user',
            UserResult(
              id: User.fromMap(r.data['data']).id!,
              name: User.fromMap(r.data['data']).name!,
              type: User.fromMap(r.data['data']).type!,
              phone: User.fromMap(r.data['data']).phone!,
              token: User.fromMap(r.data['data']).token!,
              service_type: '',
            ),
          );
        }

        PostsController postsController = PostsController();
        Get.put<PostsController>(postsController);
        NewsController newsController = NewsController();
        Get.put<NewsController>(newsController);

        initializeController.fetchUserProfileById(user.value.id!);

        print(user.value);

        if (user.value.type == "customer") {
          await _firebaseMessaging.getToken().then((value) async {
            await loginRepository.updateToken(value!);
          });
          Get.offAll(() => TapsPage());
        } else if (user.value.service != null) {
          await _firebaseMessaging.getToken().then((value) async {
            await loginRepository.updateToken(value!);
          });
          print(user.value.service);
          Get.offAll(() => TapsPage());
        } else {
          await _firebaseMessaging.getToken().then((value) async {
            await loginRepository.updateToken(value!);
          });
          // ProfilePage
          Get.offAll(
            () => ProfilePage(),
          );
        }
      });
    });
  }

  login2(String phone, String pass) async {
    phone =
        phone.startsWith('0') ? phone.replaceFirst('0', '+964') : '+964$phone';

    final result = await loginRepository.login(
      LoginRequest(
        phone: phone,
        password: pass,
      ),
    );

    result.fold((l) {
      l.errors.forEach((key, value) {
        print(value.first['error']);
        if (value.first['error'] == "Verify your account") {
          Get.offAll(
            () => RevirefyPage(
              phone: phone,
            ),
          );
        }
        Get.snackbar(
          'خطآ',
          value.first['error'],
          snackPosition: SnackPosition.BOTTOM,
        );
      });
    }, (r) async {
      tokenBox.delete('register');
      tokenBox.delete('password');
      await Network.initializeInterceptors().then((value) async {
      
        Box users = Get.find<Box>(tag: USER);
        user.value = User.fromMap(r.data['data']);
        tokenBox.put(TOKEN, user.value.token);
        tokenBox.put(ID, user.value.id);
        tokenBox.put(TYPE, user.value.type);
        if (User.fromMap(r.data['data']).type == "vendor") {
          users.put(
            'user',
            UserResult(
              id: User.fromMap(r.data['data']).id!,
              name: User.fromMap(r.data['data']).name!,
              type: User.fromMap(r.data['data']).type!,
              phone: User.fromMap(r.data['data']).phone!,
              token: User.fromMap(r.data['data']).token!,
              service_type: User.fromMap(r.data['data']).serviceType == null
                  ? ''
                  : User.fromMap(r.data['data']).serviceType!.name,
              service_id: User.fromMap(r.data['data']).service?['id'],
            ),
          );
        } else {
          users.put(
            'user',
            UserResult(
              id: User.fromMap(r.data['data']).id!,
              name: User.fromMap(r.data['data']).name!,
              type: User.fromMap(r.data['data']).type!,
              phone: User.fromMap(r.data['data']).phone!,
              token: User.fromMap(r.data['data']).token!,
              service_type: '',
            ),
          );
        }

        PostsController postsController = PostsController();
        Get.put<PostsController>(postsController);
        NewsController newsController = NewsController();
        Get.put<NewsController>(newsController);

        initializeController.fetchUserProfileById(user.value.id!);

        print(user.value);

        if (user.value.type == "customer") {
          await _firebaseMessaging.getToken().then((value) async {
            await loginRepository.updateToken(value!);
          });
          Get.offAll(() => TapsPage());
        } else if (user.value.service != null) {
          await _firebaseMessaging.getToken().then((value) async {
            await loginRepository.updateToken(value!);
          });
          print(user.value.service);
          Get.offAll(() => TapsPage());
        } else {
          await _firebaseMessaging.getToken().then((value) async {
            await loginRepository.updateToken(value!);
          });
          // ProfilePage
          Get.offAll(
            () => ProfilePage(),
          );
        }
      });
    });
  }

  resetPassword() async {
    Get.defaultDialog(
      title: '',
      content: Center(child: const CircularProgressIndicator()),
    );
    String phone = phoneResetController.value.text;

    phone =
        phone.startsWith('0') ? phone.replaceFirst('0', '+964') : '+964$phone';
    final result = await loginRepository.forgetPassword(phone);

    result.fold((l) {
      Get.back();
    }, (r) {
      Get.back();

      if (r.data["success"]) {
        Get.to(
          () => ResetPasswordPage(
            phone: phoneResetController.value.text,
          ),
        );
      }
    });
  }

  forgetPassword(String phone) async {
    Get.defaultDialog(
      title: '',
      content: Center(child: const CircularProgressIndicator()),
    );
    final result = await loginRepository.resetPassword(NewPasswordRequest(
        newPassowrd: newPasswordController.value.text,
        phone: '+964' + phone,
        otp: otpResetController.value.text));

    result.fold((l) {
      Get.back();

      showError(l.message);
    }, (r) {
      Get.back();

      if (r.data["success"]) {
        Get.offAll(() => LoginPage());
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    phoneController.value.dispose();
    phoneResetController.value.dispose();
    passwordController.value.dispose();
    otpResetController.value.dispose();
  }
}
