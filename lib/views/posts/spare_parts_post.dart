import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/car_for_sale_controller.dart';
import 'package:cyarty/controller/sparepart_controller.dart';
import 'package:cyarty/model/response/brand.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/input.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SpareParts extends StatelessWidget {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBar(),
                const Gap(25),
                CustomInput(
                  maxLines: 4,
                  iconData: Iconsax.info_circle,
                  hint: 'Write a brief description',
                  myFunction: (String? z) {},
                  node: _descNode,
                  textEditingController: _desc,
                ),
                const Gap(10),
                CustomInput(
                  iconData: Iconsax.info_circle,
                  hint: 'Price',
                  textInputType: TextInputType.number,
                  myFunction: (String? z) {},
                  node: _priceNode,
                  textEditingController: _price,
                ),
                const Gap(20),
                const Text(
                  "Spare Item Details",
                  style: TextStyle(fontSize: 14, color: secondaryColor),
                ),
                const Gap(10),
                DropdownSearch<String>(
                  items: ["old", "new"],
                  dropdownBuilder: (context, selectedItem) {
                    return Text(
                      selectedItem == null
                          ? "Item Status"
                          : selectedItem.toString(),
                      style: const TextStyle(color: Colors.grey),
                    );
                  },
                  itemAsString: (item) => item.toString(),
                  onChanged: sparePartController.setStatus,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    baseStyle: const TextStyle(color: Colors.grey),
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Item Status",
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
                          ? "Brand"
                          : selectedItem.name.toString(),
                      style: const TextStyle(color: Colors.grey),
                    );
                  },
                  itemAsString: (item) => item.name.toString(),
                  onChanged: sparePartController.setBrand,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    baseStyle: const TextStyle(color: Colors.grey),
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Brand",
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
                          ? "Model"
                          : selectedItem.name.toString(),
                      style: const TextStyle(color: Colors.grey),
                    );
                  },
                  itemAsString: (item) => item.name.toString(),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    baseStyle: const TextStyle(color: Colors.grey),
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Field",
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
                        hint: 'Year From',
                        myFunction: (String? z) {},
                        node: _yearFromNode,
                        textEditingController: _yearFrom,
                      ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: CustomInput(
                        iconData: Icons.calendar_month,
                        hint: 'Year To',
                        myFunction: (String? z) {},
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
                              sparePartController.uploadImages();
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              textBaseline: TextBaseline.ideographic,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: const [
                                Icon(
                                  Iconsax.image,
                                  color: secondaryColor,
                                ),
                                Gap(10),
                                Text(
                                  'Upload Image',
                                  style: TextStyle(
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
                                itemCount: sparePartController.files.length + 1,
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
                                              sparePartController.files[index],
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 4),
                                          child: GestureDetector(
                                            onTap: () {
                                              sparePartController
                                                  .uploadImages();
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
                Gap(10),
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
                            if (_desc.text.isEmpty) {
                              showError('يرجى ادخال التفاصيل ');
                            } else if (_price.text.isEmpty) {
                              showError('يرجى ادخال السعر ');
                            } else if (sparePartController
                                    .activeBrand.value.id ==
                                null) {
                              showError('يرجى اختيار البراند');
                            } else if (sparePartController
                                    .activeModel.value.id ==
                                null) {
                              showError('يرجى اختيار الموديل');
                            } else if (_yearFrom.text.isNotEmpty &&
                                int.parse(_yearFrom.text) < 1900) {
                              showError('يرجى التئكد من بيانات السنة ');
                            } else if (_yearTo.text.isNotEmpty &&
                                int.parse(_yearTo.text) < 1900) {
                              showError('يرجى التئكد من بيانات السنة ');
                            } else if (sparePartController.files.isEmpty) {
                              showError('يرجى اختيار بعض الصور');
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
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            textBaseline: TextBaseline.ideographic,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: const [
                              Text(
                                'POST',
                                style: TextStyle(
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
