import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/car_for_sale_controller.dart';
import 'package:cyarty/model/response/brand.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/input.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CarForSalePost extends StatelessWidget {
  CarForSalePost({super.key});
  final desc = TextEditingController();
  final descNode = FocusNode();
  final price = TextEditingController();
  final priceNode = FocusNode();
  final year = TextEditingController();
  final yearNode = FocusNode();
  final color = TextEditingController();
  final colorNode = FocusNode();
  final distance = TextEditingController();
  final distanceNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    CarForSaleController carForSaleController =
        Get.put<CarForSaleController>(CarForSaleController());
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: CustomDrawer(active: 'Home'),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBar(),
                const Gap(25),
                CustomInput(
                  maxLines: 4,
                  iconData: Iconsax.info_circle,
                  hint: 'Write a brief description'.tr,
                  myFunction: (String? z) {
                    return null;
                  },
                  node: descNode,
                  textEditingController: desc,
                ),
                const Gap(10),
                CustomInput(
                  iconData: Iconsax.info_circle,
                  hint: 'Price'.tr,
                  textInputType: TextInputType.number,
                  myFunction: (String? z) {
                    return null;
                  },
                  node: priceNode,
                  textEditingController: price,
                ),
                const Gap(20),
                Text(
                  "Car Details".tr,
                  style: const TextStyle(fontSize: 14, color: secondaryColor),
                ),
                const Gap(10),
                DropdownSearch<Brand>(
                  items: carForSaleController.brands,
                  dropdownBuilder: (context, selectedItem) {
                    return Text(
                      selectedItem == null
                          ? "Brand".tr
                          : selectedItem.name.toString(),
                      style: const TextStyle(color: Colors.grey),
                    );
                  },
                  itemAsString: (item) => item.name.toString(),
                  onChanged: carForSaleController.setBrand,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    baseStyle: const TextStyle(color: Colors.grey),
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Brand".tr,
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.white,
                      border: outline,
                      enabledBorder: outline,
                      errorBorder: outline,
                      focusedBorder: outline,
                      disabledBorder: outline,
                    ),
                  ),
                  popupProps: const PopupProps.bottomSheet(
                    showSearchBox: true,
                    bottomSheetProps: BottomSheetProps(
                      elevation: 16,
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),
                const Gap(10),
                DropdownSearch<Models>(
                  items: carForSaleController.models,
                  dropdownBuilder: (context, selectedItem) {
                    return Text(
                      selectedItem == null
                          ? "Model".tr
                          : selectedItem.name.toString(),
                      style: const TextStyle(color: Colors.grey),
                    );
                  },
                  itemAsString: (item) => item.name.toString(),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    baseStyle: const TextStyle(color: Colors.grey),
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Field".tr,
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.white,
                      border: outline,
                      enabledBorder: outline,
                      errorBorder: outline,
                      focusedBorder: outline,
                      disabledBorder: outline,
                    ),
                  ),
                  popupProps: const PopupProps.bottomSheet(
                    showSearchBox: true,
                    bottomSheetProps: BottomSheetProps(
                      elevation: 16,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  onChanged: carForSaleController.setModels,
                ),
                const Gap(10),
                CustomInput(
                  iconData: Iconsax.calendar,
                  hint: 'year'.tr,
                  textInputType: TextInputType.number,
                  myFunction: (String? z) {
                    return null;
                  },
                  node: yearNode,
                  textEditingController: year,
                ),
                const Gap(10),
                CustomInput(
                  iconData: Iconsax.color_swatch,
                  hint: 'Color'.tr,
                  myFunction: (String? z) {
                    return null;
                  },
                  node: colorNode,
                  textEditingController: color,
                ),
                const Gap(10),
                CustomInput(
                  iconData: Icons.social_distance,
                  hint: 'Distance (KM)'.tr,
                  myFunction: (String? z) {
                    return null;
                  },
                  node: distanceNode,
                  textEditingController: distance,
                ),
                const Gap(10),
                Obx(
                  () => carForSaleController.files.isEmpty
                      ? SizedBox(
                          width: size.width,
                          height: size.height * 0.050,
                          child: ElevatedButton(
                            style: btnStyle,
                            onPressed: () {
                              showAdaptiveActionSheet(
                                context: context,
                                title: const Text('Share Image'),
                                androidBorderRadius: 30,
                                actions: <BottomSheetAction>[
                                  BottomSheetAction(
                                      title: const Text(
                                        'Gallery',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      onPressed: (context) {
                                        carForSaleController.uploadImages();
                                      }),
                                  BottomSheetAction(
                                      title: const Text(
                                        'Take Picture',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      onPressed: (context) {
                                        carForSaleController.uploadImages2();
                                      }),
                                ],
                                cancelAction: CancelAction(
                                    title: const Text(
                                        'Cancel')), // onPressed parameter is optional by default will dismiss the ActionSheet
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
                                const Gap(10),
                                Text(
                                  'UPLOAD IMAGES'.tr,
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
                                itemCount:
                                    carForSaleController.files.length + 1,
                                itemBuilder: (BuildContext ctx, index) {
                                  return index !=
                                          carForSaleController.files.length
                                      ? Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 4),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            child: Image.file(
                                              carForSaleController.files[index],
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 4),
                                          child: GestureDetector(
                                            onTap: () {
                                              showAdaptiveActionSheet(
                                                context: context,
                                                title:
                                                    const Text('Share Image'),
                                                androidBorderRadius: 30,
                                                actions: <BottomSheetAction>[
                                                  BottomSheetAction(
                                                      title: const Text(
                                                        'Gallery',
                                                        style: TextStyle(
                                                            fontSize: 14),
                                                      ),
                                                      onPressed: (context) {
                                                        carForSaleController
                                                            .uploadImages();
                                                      }),
                                                  BottomSheetAction(
                                                      title: const Text(
                                                        'Take Picture',
                                                        style: TextStyle(
                                                            fontSize: 14),
                                                      ),
                                                      onPressed: (context) {
                                                        carForSaleController
                                                            .uploadImages2();
                                                      }),
                                                ],
                                                cancelAction: CancelAction(
                                                    title: const Text(
                                                        'Cancel')), // onPressed parameter is optional by default will dismiss the ActionSheet
                                              );
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          15)),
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
                            const Gap(10),
                          ],
                        ),
                ),
                const Gap(10),
                SizedBox(
                  width: size.width,
                  height: size.height * 0.050,
                  child: Obx(() => carForSaleController.sending.value
                      ? const Center(
                          child:
                              CircularProgressIndicator(color: secondaryColor),
                        )
                      : ElevatedButton(
                          style: btnStyle.copyWith(
                            backgroundColor: MaterialStateProperty.all(
                              const Color(0xff004ABC),
                            ),
                          ),
                          onPressed: () {
                            if (desc.text.isEmpty) {
                              showError('err_description'.tr);
                            } else if (price.text.isEmpty) {
                              showError('err_price'.tr);
                            } else if (carForSaleController
                                    .activeBrand.value.id ==
                                null) {
                              showError('select brand'.tr);
                            } else if (carForSaleController
                                    .activeModel.value.id ==
                                null) {
                              showError('select model'.tr);
                            } else if (year.text.isNotEmpty &&
                                int.parse(year.text) < 1900) {
                              showError('check input'.tr);
                            } else if (distance.text.isEmpty) {
                              showError('check input'.tr);
                            } else {
                              carForSaleController.postData(
                                  desc.text,
                                  int.parse(price.text),
                                  int.parse(
                                      year.text.isEmpty ? '0' : year.text),
                                  color.text,
                                  int.parse(distance.text.isEmpty
                                      ? '0'
                                      : distance.text));
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            textBaseline: TextBaseline.ideographic,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'POST'.tr,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        )),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
