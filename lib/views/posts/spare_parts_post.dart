import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/sparepart_controller.dart';
import 'package:cyarty/model/response/brand.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/input.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SpareParts extends StatelessWidget {
  final _sparePartKey = GlobalKey<FormState>();
  final _desc = TextEditingController();
  final _descNode = FocusNode();
  final _price = TextEditingController();
  final _priceNode = FocusNode();
  final _status = TextEditingController();
  final _statusrNode = FocusNode();
  final _yearFrom = TextEditingController();
  final _yearFromNode = FocusNode();
  final _yearTo = TextEditingController();
  final _yearToNode = FocusNode();

  SpareParts({super.key});

  @override
  Widget build(BuildContext context) {
    SparePartController sparePartController =
        Get.put<SparePartController>(SparePartController());
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: CustomDrawer(active: 'Home'),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _sparePartKey,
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
                    node: _descNode,
                    textEditingController: _desc,
                  ),
                  const Gap(10),
                  CustomInput(
                    iconData: Iconsax.info_circle,
                    hint: 'Price'.tr,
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
                  const Gap(20),
                  Text(
                    "Spare Item Details".tr,
                    style: const TextStyle(fontSize: 14, color: secondaryColor),
                  ),
                  const Gap(10),
                  DropdownSearch<String>(
                    items: const ["old", "new"],
                    dropdownBuilder: (context, selectedItem) {
                      return Text(
                        selectedItem == null
                            ? "Item Status".tr
                            : selectedItem.toString().tr,
                        style: const TextStyle(color: Colors.grey),
                      );
                    },
                    itemAsString: (item) => item.toString(),
                    onChanged: sparePartController.setStatus,
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      baseStyle: const TextStyle(color: Colors.grey),
                      dropdownSearchDecoration: InputDecoration(
                        hintText: "Item Status".tr,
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
                  DropdownSearch<Brand>(
                    items: sparePartController.brands,
                    dropdownBuilder: (context, selectedItem) {
                      return Text(
                        selectedItem == null
                            ? "Brand".tr
                            : selectedItem.name.toString(),
                        style: const TextStyle(color: Colors.grey),
                      );
                    },
                    itemAsString: (item) => item.name.toString(),
                    onChanged: sparePartController.setBrand,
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
                    items: sparePartController.models,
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
                    onChanged: sparePartController.setModels,
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      Expanded(
                        child: CustomInput(
                          iconData: Icons.calendar_month,
                          hint: 'Year From'.tr,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                          ],
                          myFunction: (String? z) {
                            return null;
                          },
                          node: _yearFromNode,
                          textEditingController: _yearFrom,
                        ),
                      ),
                      const Gap(10),
                      Expanded(
                        child: CustomInput(
                          iconData: Icons.calendar_month,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                          ],
                          hint: 'Year To'.tr,
                          myFunction: (String? z) {
                            return null;
                          },
                          node: _yearToNode,
                          textEditingController: _yearTo,
                        ),
                      ),
                    ],
                  ),
                  const Gap(10),
                  Obx(
                    () => sparePartController.files.isEmpty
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
                                          sparePartController.uploadImages();
                                        }),
                                    BottomSheetAction(
                                        title: const Text(
                                          'Take Picture',
                                          style: TextStyle(fontSize: 14),
                                        ),
                                        onPressed: (context) {
                                          sparePartController.uploadImages2();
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
                                      sparePartController.files.length + 1,
                                  itemBuilder: (BuildContext ctx, index) {
                                    return index !=
                                            sparePartController.files.length
                                        ? Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 4),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              child: Image.file(
                                                sparePartController
                                                    .files[index],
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
                                                          sparePartController
                                                              .uploadImages();
                                                        }),
                                                    BottomSheetAction(
                                                        title: const Text(
                                                          'Take Picture',
                                                          style: TextStyle(
                                                              fontSize: 14),
                                                        ),
                                                        onPressed: (context) {
                                                          sparePartController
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
                    child: Obx(() => sparePartController.sending.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: secondaryColor,
                            ),
                          )
                        : ElevatedButton(
                            style: btnStyle.copyWith(
                              backgroundColor: MaterialStateProperty.all(
                                const Color(0xff004ABC),
                              ),
                            ),
                            onPressed: () {
                              if (_sparePartKey.currentState!.validate()) {
                                if (_desc.text.isEmpty) {
                                  showError('err_description'.tr);
                                } else if (_price.text.isEmpty) {
                                  showError('err_price'.tr);
                                } else if (sparePartController
                                        .activeBrand.value.id ==
                                    null) {
                                  showError('select brand'.tr);
                                } else if (sparePartController
                                        .activeModel.value.id ==
                                    null) {
                                  showError('select model'.tr);
                                } else if (_yearFrom.text.isNotEmpty &&
                                    int.parse(_yearFrom.text) < 1900) {
                                  showError('check input'.tr);
                                } else if (_yearTo.text.isNotEmpty &&
                                    int.parse(_yearTo.text) < 1900) {
                                  showError('check input'.tr);
                                } else if (sparePartController.files.isEmpty) {
                                  showError('image_upload_err'.tr);
                                } else {
                                  sparePartController.postData(
                                      _desc.text,
                                      int.parse(_price.text),
                                      int.parse(_yearFrom.text.isEmpty
                                          ? '0'
                                          : _yearFrom.text),
                                      int.parse(_yearTo.text.isEmpty
                                          ? '0'
                                          : _yearTo.text));
                                }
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
      ),
    );
  }
}
