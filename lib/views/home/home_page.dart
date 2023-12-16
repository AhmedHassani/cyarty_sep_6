import "package:flutter/material.dart";
import "package:get/get.dart";

import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/views/login/login_page.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox.square(dimension: 30),
              Text(
                l10n.welcomeTo,
                style: const TextStyle(fontSize: 44, color: Colors.white),
              ),
              const SizedBox.square(dimension: 30),
              Row(
                children: [
                  Expanded(
                    child: Assets.images.logo.image(),
                  ),
                  const SizedBox.square(dimension: 20),
                  Expanded(
                    child: Column(
                      children: [
                        Image.asset("assets/images/cyarty.png"),
                        const SizedBox.square(dimension: 15),
                        Image.asset("assets/images/cyarty2.png"),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: size.width,
                height: size.height * 0.055,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Get.offAll(const LoginPage());
                  },
                  child: Text(
                    "GET STARTED".tr,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
