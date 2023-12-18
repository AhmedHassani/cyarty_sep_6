import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/sparepart_controller.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/widgets/drawer.dart";
import "package:cyarty/widgets/input.dart";
import "package:cyarty/widgets/top_bar.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:iconsax/iconsax.dart";
import "package:quickalert/quickalert.dart";

class SpareParts extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final _desc = TextEditingController();
  final _descNode = FocusNode();
  final _price = TextEditingController();
  final _priceNode = FocusNode();

  SpareParts({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(SparePartController());
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const AppDrawer(active: "Home"),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _formKey,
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
                  Text(
                    "Spare Item Details".tr,
                    style: const TextStyle(fontSize: 14, color: secondaryColor),
                  ),
                  const SizedBox.square(dimension: 10),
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
                    itemAsString: (item) => item.toString().tr,
                    onChanged: c.setStatus,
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
                  const SizedBox.square(dimension: 10),
                  DropdownSearch<BrandModel>(
                    items: c.brands,
                    dropdownBuilder: (context, selectedItem) {
                      return Text(
                        selectedItem == null
                            ? "BrandModel".tr
                            : selectedItem.name.toString(),
                        style: const TextStyle(color: Colors.grey),
                      );
                    },
                    itemAsString: (item) => item.name.toString(),
                    onChanged: c.setBrand,
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      baseStyle: const TextStyle(color: Colors.grey),
                      dropdownSearchDecoration: InputDecoration(
                        hintText: "BrandModel".tr,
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
                  const SizedBox.square(dimension: 10),
                  DropdownSearch<CarModelsModel>(
                    items: c.models,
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
                    onChanged: c.setModels,
                  ),
                  const SizedBox.square(dimension: 10),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text("Select Year".tr),
                                  content: SizedBox(
                                    width: 300,
                                    height: 300,
                                    child: YearPicker(
                                      firstDate:
                                          DateTime(DateTime.now().year - 13, 1),
                                      // lastDate: DateTime.now(),
                                      lastDate: DateTime(2100),
                                      initialDate: DateTime.now(),
                                      selectedDate: c.selectedYear.value,
                                      onChanged: (DateTime dateTime) {
                                        c.selectFromYear(dateTime);

                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            height: context.height * 0.07,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              border: Border.all(color: Colors.grey),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  color: Colors.grey,
                                  size: 24,
                                ),
                                const SizedBox.square(dimension: 10),
                                Obx(
                                  () => Visibility(
                                    visible:
                                        c.selectedYearString.value.isNotEmpty,
                                    replacement: Text(
                                      "Year From".tr,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                    child: Text(
                                      c.selectedYearString.value,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox.square(dimension: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text("Select Year".tr),
                                  content: SizedBox(
                                    width: 300,
                                    height: 300,
                                    child: YearPicker(
                                      firstDate:
                                          DateTime(DateTime.now().year - 13, 1),
                                      // lastDate: DateTime.now(),
                                      lastDate: DateTime(2100),
                                      initialDate: DateTime.now(),
                                      selectedDate: c.selectedToYear.value,
                                      onChanged: (DateTime dateTime) {
                                        c.selectToYear(dateTime);

                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            height: context.height * 0.07,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              border: Border.all(color: Colors.grey),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  color: Colors.grey,
                                  size: 24,
                                ),
                                const SizedBox.square(dimension: 10),
                                Obx(
                                  () => Visibility(
                                    visible:
                                        c.selectedToYearString.value.isNotEmpty,
                                    replacement: Text(
                                      "Year To".tr,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                    child: Text(
                                      c.selectedToYearString.value,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox.square(dimension: 10),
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
                                    title: const Text(
                                      "Cancel",
                                    ),
                                  ), // onPressed parameter is optional by default will dismiss the ActionSheet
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
                                                        const EdgeInsets.all(
                                                      8.0,
                                                    ),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        QuickAlert.show(
                                                          context: context,
                                                          type: QuickAlertType
                                                              .confirm,
                                                          text: "delete_img".tr,
                                                          confirmBtnText:
                                                              "yes".tr,
                                                          cancelBtnText:
                                                              "no".tr,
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
                                                        c.uploadImages2(
                                                          context,
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                  cancelAction: CancelAction(
                                                    title: const Text(
                                                      "Cancel",
                                                    ),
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
                                if (_formKey.currentState!.validate()) {
                                  if (_desc.text.isEmpty) {
                                    showError(
                                      context: context,
                                      message: "err_description".tr,
                                    );
                                  } else if (_price.text.isEmpty) {
                                    showError(
                                      context: context,
                                      message: "err_price".tr,
                                    );
                                  } else if (c.activeBrand.value.id == null) {
                                    showError(
                                      context: context,
                                      message: "select brand".tr,
                                    );
                                  } else if (c.activeModel.value.id == null) {
                                    showError(
                                      context: context,
                                      message: "select model".tr,
                                    );
                                  } else if (c.selectedYearString.isEmpty) {
                                    showError(
                                      context: context,
                                      message: "check input".tr,
                                    );
                                  } else if (c.selectedToYearString.isEmpty) {
                                    showError(
                                      context: context,
                                      message: "check input".tr,
                                    );
                                  } else if (c.files.isEmpty) {
                                    showError(
                                      context: context,
                                      message: "image_upload_err".tr,
                                    );
                                  } else {
                                    c.postData(
                                      context,
                                      _desc.text,
                                      int.parse(_price.text),
                                      int.parse(
                                        c.selectedYearString.value,
                                      ),
                                      int.parse(
                                        c.selectedToYearString.value,
                                      ),
                                    );
                                  }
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
      ),
    );
  }
}
