import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/road_assistant_controller.dart";
import "package:cyarty/views/widgets/custom_drawer.dart";
import "package:cyarty/views/widgets/input.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:iconsax/iconsax.dart";
import "package:quickalert/quickalert.dart";

class RoadAssistant extends StatefulWidget {
  const RoadAssistant({super.key});

  @override
  State<RoadAssistant> createState() => _RoadAssistantState();
}

class _RoadAssistantState extends State<RoadAssistant> {
  final FocusNode _descNode = FocusNode();
  final TextEditingController _desc = TextEditingController();
  final FocusNode _priceNode = FocusNode();
  final TextEditingController _price = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final c = Get.put(RoadAssistantController());
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const CustomDrawer(active: "Home"),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DefaultAppBar(),
                const SizedBox.square(dimension: 25),
                CustomInput(
                  maxLines: 4,
                  iconData: Iconsax.info_circle,
                  hint: "Write a brief description".tr,
                  myFunction: (String? z) {
                    return null;
                  },
                  node: _descNode,
                  textEditingController: _desc,
                ),
                const SizedBox.square(dimension: 10),
                CustomInput(
                  iconData: Iconsax.info_circle,
                  hint: "Price".tr,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                  ],
                  textInputType: TextInputType.number,
                  myFunction: (String? z) {
                    return null;
                  },
                  node: _priceNode,
                  textEditingController: _price,
                ),
                const SizedBox.square(dimension: 20),
                Obx(
                  () => c.files.isEmpty
                      ? SizedBox(
                          width: size.width,
                          height: size.height * 0.050,
                          child: ElevatedButton(
                            style: buttonStyle.copyWith(
                              backgroundColor: MaterialStateProperty.all(
                                const Color(0xffffffff),
                              ),
                            ),
                            onPressed: () {
                              showAdaptiveActionSheet(
                                context: context,
                                title: const Text("Share Image"),
                                androidBorderRadius: 30,
                                actions: <BottomSheetAction>[
                                  BottomSheetAction(
                                    title: const Text(
                                      "Gallery",
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    onPressed: (context) {
                                      c.uploadImages(context);
                                    },
                                  ),
                                  BottomSheetAction(
                                    title: const Text(
                                      "Take Picture",
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    onPressed: (context) {
                                      c.uploadImages2(context);
                                    },
                                  ),
                                ],
                                cancelAction: CancelAction(
                                  title: const Text("Cancel"),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              textBaseline: TextBaseline.ideographic,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Icon(
                                  Iconsax.image,
                                  color: secondaryColor,
                                ),
                                const SizedBox.square(dimension: 10),
                                Text(
                                  "UPLOAD IMAGES".tr,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            Obx(
                              () => GridView.builder(
                                shrinkWrap: true,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                ),
                                itemCount: c.files.length + 1,
                                itemBuilder: (BuildContext ctx, index) {
                                  return index != c.files.length
                                      ? Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 4,
                                          ),
                                          child: Stack(
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                child: Image.file(
                                                  c.files[index],
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topRight,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      QuickAlert.show(
                                                        context: context,
                                                        type: QuickAlertType
                                                            .confirm,
                                                        text: "delete_img".tr,
                                                        confirmBtnText:
                                                            "yes".tr,
                                                        cancelBtnText: "no".tr,
                                                        confirmBtnColor:
                                                            Colors.green,
                                                        onConfirmBtnTap: () {
                                                          c.removeImage(
                                                            index,
                                                          );
                                                        },
                                                      );
                                                    },
                                                    child: const Icon(
                                                      Icons.delete,
                                                      size: 24,
                                                      color: Colors.redAccent,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 4,
                                          ),
                                          child: GestureDetector(
                                            onTap: () {
                                              showAdaptiveActionSheet(
                                                context: context,
                                                title:
                                                    const Text("Share Image"),
                                                androidBorderRadius: 30,
                                                actions: <BottomSheetAction>[
                                                  BottomSheetAction(
                                                    title: const Text(
                                                      "Gallery",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    onPressed: (context) {
                                                      c.uploadImages(context);
                                                    },
                                                  ),
                                                  BottomSheetAction(
                                                    title: const Text(
                                                      "Take Picture",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    onPressed: (context) {
                                                      c.uploadImages2(context);
                                                    },
                                                  ),
                                                ],
                                                cancelAction: CancelAction(
                                                  title: const Text("Cancel"),
                                                ), // onPressed parameter is optional by default will dismiss the ActionSheet
                                              );
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                  15,
                                                ),
                                              ),
                                              child: const Center(
                                                child: Icon(
                                                  Iconsax.add,
                                                  size: 46,
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                },
                              ),
                            ),
                            const SizedBox.square(dimension: 10),
                          ],
                        ),
                ),
                const SizedBox.square(dimension: 10),
                SizedBox(
                  width: size.width,
                  height: size.height * 0.050,
                  child: Obx(
                    () => c.sending.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: secondaryColor,
                            ),
                          )
                        : ElevatedButton(
                            style: buttonStyle.copyWith(
                              backgroundColor: MaterialStateProperty.all(
                                secondaryColor,
                              ),
                            ),
                            onPressed: () {
                              if (c.files.isEmpty) {
                                showError(
                                  context: context,
                                  message: "image_upload_err".tr,
                                );
                              } else {
                                c.postData(
                                  context,
                                  _desc.text,
                                  int.parse(_price.text),
                                );
                              }
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              textBaseline: TextBaseline.ideographic,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "POST".tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
