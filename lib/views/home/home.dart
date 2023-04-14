import 'package:cyarty/views/login/login.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(30),
              Text(
                'WELCOME \nTO'.tr,
                style: const TextStyle(fontSize: 44, color: Colors.white),
              ),
              const Gap(30),
              Row(
                children: [
                  Expanded(
                    child: Image.asset(
                      'assets/images/logo.png',
                    ),
                  ),
                  const Gap(20),
                  Expanded(
                    child: Column(
                      children: [
                        Image.asset('assets/images/cyarty.png'),
                        const Gap(15),
                        Image.asset('assets/images/cyarty2.png'),
                      ],
                    ),
                  )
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
                    Get.offAll(LoginPage());
                  },
                  child: Text(
                    'GET STARTED'.tr,
                    style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.normal),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
