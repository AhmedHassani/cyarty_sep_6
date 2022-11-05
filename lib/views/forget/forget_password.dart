import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPassword extends StatelessWidget {
  final mykey = GlobalKey<FormState>();
  FocusNode phoneNode = FocusNode();
  LoginController loginController = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            height: size.height * 0.8,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Form(
                key: mykey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BackButton(
                      color: Colors.white,
                    ),
                    const Gap(15),
                    const Text(
                      'FORGOT \nPASSWORD',
                      style: TextStyle(fontSize: 44, color: Colors.white),
                    ),
                    const Gap(35),
                    TextFormField(
                        focusNode: phoneNode,
                        controller: loginController.phoneResetController.value,
                        keyboardType: TextInputType.phone,
                        validator: (String? value) {
                          if (value!.length < 11) {
                            return "phone number should be at least 11 number";
                          }
                          return null;
                        },
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: 'PHONE NUMBER',
                          hintStyle: const TextStyle(color: Colors.grey),
                          prefixIcon: const Icon(
                            Iconsax.mobile,
                            color: Colors.grey,
                            size: 24,
                          ),
                          filled: true, //<
                          fillColor: Colors.white,
                          focusColor: Colors.white,
                          border: outline,
                          enabledBorder: outline,
                          errorBorder: outline,
                          focusedBorder: outline,
                          disabledBorder: outline,
                        ),
                        onEditingComplete: () {
                          phoneNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          phoneNode.unfocus();
                        },
                        onSaved: (newValue) {
                          phoneNode.unfocus();
                        }),
                    const Spacer(),
                    SizedBox(
                      width: size.width,
                      height: size.height * 0.05,
                      child: ElevatedButton(
                        style: btnStyle,
                        onPressed: () {
                          loginController.resetPassword();
                        },
                        child: const Text(
                          'VERIFY',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
