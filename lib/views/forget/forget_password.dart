import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class ForgetPassword extends StatelessWidget {
  final mykey = GlobalKey<FormState>();
  FocusNode phoneNode = FocusNode();
  LoginController loginController = Get.find<LoginController>();

  ForgetPassword({super.key});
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
                     Text(
                      'FORGOT \nPASSWORD'.tr,
                      style: const TextStyle(fontSize: 44, color: Colors.white),
                    ),
                    const Gap(35),
                    IntlPhoneField(
                      controller: loginController.phoneResetController.value,
                      decoration: InputDecoration(
                        hintText: 'PHONE NUMBER'.tr,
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
                      validator: (p0) {
                        if (p0!.number.length < 10) {
                          return "phone number should be at least 10 number".tr;
                        }
                        return null;
                      },
                      initialCountryCode: 'IQ',
                      onChanged: (phone) {
                        print(phone.completeNumber);
                      },
                      onCountryChanged: (country) {
                        print('Country changed to: ${country.name}');
                      },
                    ),
                    const Spacer(),
                    SizedBox(
                      width: size.width,
                      height: size.height * 0.05,
                      child: ElevatedButton(
                        style: btnStyle,
                        onPressed: () {
                          loginController.resetPassword();
                        },
                        child:  Text(
                          'VERIFY'.tr,
                          style: const TextStyle(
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
