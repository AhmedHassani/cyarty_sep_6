import "dart:async";

import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/verify_controller.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:get/get.dart";

class ReverifyPage extends StatefulWidget {
  const ReverifyPage({
    super.key,
    required this.phone,
  });

  final String phone;

  @override
  State<ReverifyPage> createState() => _ReverifyPageState();
}

class _ReverifyPageState extends State<ReverifyPage> {
  VerifyController verifyController =
      Get.put<VerifyController>(VerifyController());

  late Timer _timer;
  bool enabled = true;
  Duration myDuration = const Duration(minutes: 1);

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      const reduceSecondsBy = 1;
      setState(() {
        final seconds = myDuration.inSeconds - reduceSecondsBy;
        if (seconds < 0) {
          enabled = false;
          _timer.cancel();
        } else {
          myDuration = Duration(seconds: seconds);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            height: size.height * 0.8,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Verify",
                    style: TextStyle(fontSize: 32, color: Colors.white),
                  ),
                  const SizedBox.square(dimension: 50),
                  const Center(
                    child: Text(
                      "We have sent a 6 digit OTP to your phone",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                  const SizedBox.square(dimension: 20),
                  TextFormField(
                    controller: verifyController.otpController.value,
                    validator:
                        context.validator(optional: false).maxLength(6).build(),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(hintText: context.l10n.otp),
                  ),
                  const SizedBox.square(dimension: 10),
                  Center(
                    child: Text(
                      "00:${myDuration.inSeconds}",
                      style: const TextStyle(
                        color: Color(0xff999999),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox.square(dimension: 10),
                  const Spacer(),
                  FilledButton(
                    onPressed: enabled
                        ? () async {
                            bool success = await verifyController.verify(
                              context,
                              widget.phone,
                            );
                            if (success) {
                              _timer.cancel();
                              Get.offAll(const LoginPage());
                            }
                          }
                        : null,
                    child: Text(context.l10n.verify),
                  ),
                  const SizedBox.square(dimension: 25),
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        if (!enabled) {
                          bool success = await verifyController.resendOtp(
                            context,
                            widget.phone,
                          );
                          if (success) {
                            setState(() {
                              enabled = true;
                              myDuration = const Duration(minutes: 1);
                              _timer = Timer.periodic(
                                  const Duration(seconds: 1), (timer) {
                                const reduceSecondsBy = 1;
                                setState(() {
                                  final seconds =
                                      myDuration.inSeconds - reduceSecondsBy;
                                  if (seconds < 0) {
                                    enabled = false;
                                    _timer.cancel();
                                  } else {
                                    myDuration = Duration(seconds: seconds);
                                  }
                                });
                              });
                            });
                          }
                        }
                      },
                      child: Text(
                        "Resend",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: enabled ? Colors.grey : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
