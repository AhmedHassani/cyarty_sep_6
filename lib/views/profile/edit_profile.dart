import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/edit_profile.dart';
import 'package:cyarty/model/response/city.dart';
import 'package:cyarty/model/response/governorate.dart';
import 'package:cyarty/model/response/service_type.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/input.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  @override
  Widget build(BuildContext context) {
    EditProfileController editProfileController =
        Get.put<EditProfileController>(EditProfileController());

    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      drawer: const CustomDrawer(
        active: 'Profile',
      ),
      body: Obx(
        () => editProfileController.loading.value
            ? const Center(
                child: CircularProgressIndicator(color: secondaryColor),
              )
            : SafeArea(
                child: SingleChildScrollView(
                    child: SizedBox(
                  width: size.width,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IndexedStack(
                      index: editProfileController.index.value,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const TopBar(),
                            const SizedBox.square(dimension: 20),
                            Text(
                              'WELCOME \nTO'.tr,
                              style: const TextStyle(
                                fontSize: 25,
                                color: Color(0xff004ABC),
                              ),
                            ),
                            const SizedBox.square(dimension: 10),
                            Text(
                              editProfileController
                                  .fullNameController.value.text,
                              style: const TextStyle(
                                  fontSize: 16, color: Color(0xff999999)),
                            ),
                            const Divider(
                              thickness: 1,
                              color: Color(0xff707070),
                            ),
                            const SizedBox.square(dimension: 10),
                            CustomInput(
                              iconData: Iconsax.user,
                              hint: 'FullName'.tr,
                              myFunction: (String? z) {
                                if (z!.length < 4) {
                                  return "Full Name should be at least 3 char";
                                }
                                return null;
                              },
                              textEditingController: editProfileController
                                  .fullNameController.value,
                              node: editProfileController.fullNameNode,
                            ),
                            const SizedBox.square(dimension: 10),
                            IntlPhoneField(
                              controller:
                                  editProfileController.phoneController.value,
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
                                  return "phone number should be at least 10 number"
                                      .tr;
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
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type !=
                                      "vendor",
                              child: Center(
                                child: SizedBox(
                                  width: size.width * 0.8,
                                  height: size.height * 0.05,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    onPressed: () {
                                      editProfileController
                                          .updateCustomerProfileData();
                                    },
                                    child: Center(
                                      child: Text(
                                        'Update profile'.toUpperCase().tr,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: DropdownSearch<ServiceType>(
                                items: editProfileController.serviceTypes,
                                dropdownBuilder: (context, selectedItem) {
                                  return Text(
                                    selectedItem?.name ?? 'Field'.tr,
                                    style: const TextStyle(color: Colors.grey),
                                  );
                                },
                                selectedItem: editProfileController
                                            .serviceTypes.isNotEmpty &&
                                        editProfileController
                                                .activeServiceType.value !=
                                            0
                                    ? editProfileController.serviceTypes
                                        .firstWhere((p0) =>
                                            p0.id ==
                                            editProfileController
                                                .activeServiceType.value)
                                    : null,
                                itemAsString: (item) => item.name,
                                onChanged: editProfileController.setServiceType,
                                dropdownDecoratorProps: DropDownDecoratorProps(
                                  baseStyle:
                                      const TextStyle(color: Colors.grey),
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
                              ),
                            ),
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: CustomInput(
                                iconData: Iconsax.category_2,
                                hint: 'Service Name'.tr,
                                myFunction: (String? z) {
                                  if (GetUtils.isEmail(z!)) {
                                    return "incorrect email format";
                                  }
                                  return null;
                                },
                                node: editProfileController.service,
                                textEditingController: editProfileController
                                    .serviceController.value,
                              ),
                            ),
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: DropdownSearch<Governorate>(
                                items: editProfileController.governorates,
                                dropdownBuilder: (context, selectedItem) {
                                  return Text(
                                    selectedItem?.name ?? 'Governorate'.tr,
                                    style: const TextStyle(color: Colors.grey),
                                  );
                                },
                                itemAsString: (item) => item.name,
                                onChanged: editProfileController.setCity,
                                selectedItem: editProfileController
                                            .governorates.isNotEmpty &&
                                        editProfileController
                                                .activeServiceGovernorate
                                                .value !=
                                            0
                                    ? editProfileController.governorates
                                        .where((p0) =>
                                            p0.id ==
                                            editProfileController
                                                .activeServiceGovernorate.value)
                                        .first
                                    : null,
                                dropdownDecoratorProps: DropDownDecoratorProps(
                                  baseStyle:
                                      const TextStyle(color: Colors.grey),
                                  dropdownSearchDecoration: InputDecoration(
                                    hintText: "Governorate".tr,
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
                            ),
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: DropdownSearch<City>(
                                items: editProfileController.city,
                                dropdownBuilder: (context, selectedItem) {
                                  return Text(
                                    selectedItem?.name ?? 'City'.tr,
                                    style: const TextStyle(color: Colors.grey),
                                  );
                                },
                                itemAsString: (item) => item.name,
                                selectedItem:
                                    editProfileController.city.isNotEmpty &&
                                            editProfileController
                                                    .activeServiceCity.value !=
                                                0
                                        ? editProfileController.city.firstWhere(
                                            (p0) =>
                                                p0.id ==
                                                editProfileController
                                                    .activeServiceCity.value)
                                        : null,
                                onChanged: editProfileController.setServiceCity,
                                dropdownDecoratorProps: DropDownDecoratorProps(
                                  baseStyle:
                                      const TextStyle(color: Colors.grey),
                                  dropdownSearchDecoration: InputDecoration(
                                    hintText: "City".tr,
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
                            ),
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: CustomInput(
                                iconData: Iconsax.location,
                                hint: 'Address'.tr,
                                myFunction: (String? z) {
                                  return null;
                                },
                                node: editProfileController.address,
                                textEditingController: editProfileController
                                    .addressController.value,
                              ),
                            ),
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: CustomInput(
                                iconData: Iconsax.user_octagon,
                                hint: 'Description'.tr,
                                myFunction: (String? z) {
                                  return null;
                                },
                                node: editProfileController.desc,
                                textEditingController:
                                    editProfileController.descController.value,
                              ),
                            ),
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: Obx(() => editProfileController
                                      .profile.value.service!.images!.isNotEmpty
                                  ? SizedBox(
                                      height: size.height * 0.2,
                                      child: ListView.builder(
                                        itemCount:
                                            editProfileController.images.length,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          return Container(
                                            width: size.width * 0.45,
                                            padding: const EdgeInsets.all(8),
                                            child: Stack(
                                              fit: StackFit.passthrough,
                                              children: [
                                                FittedBox(
                                                  fit: BoxFit.fill,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            25),
                                                    child: Image.network(
                                                      getImage(
                                                        editProfileController
                                                            .images[index]
                                                            .imagePath!,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  color: Colors.black
                                                      .withOpacity(0.3),
                                                ),
                                                Align(
                                                  alignment: Alignment.topRight,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        QuickAlert.show(
                                                          context: context,
                                                          type: QuickAlertType
                                                              .confirm,
                                                          text: 'delete_img'.tr,
                                                          confirmBtnText:
                                                              'yes'.tr,
                                                          cancelBtnText:
                                                              'no'.tr,
                                                          confirmBtnColor:
                                                              Colors.green,
                                                          onConfirmBtnTap: () {
                                                            editProfileController
                                                                .removeImage(
                                                                    editProfileController
                                                                        .images[
                                                                            index]
                                                                        .id!,
                                                                    index);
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
                                                )
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                  : Container()),
                            ),
                            const SizedBox.square(dimension: 10),
                            Visibility(
                              visible:
                                  editProfileController.profile.value.type ==
                                      "vendor",
                              child: SizedBox(
                                width: size.width,
                                height: size.height * 0.055,
                                child: ElevatedButton(
                                  style: btnStyle,
                                  onPressed: () {
                                    editProfileController.updateProfile();
                                  },
                                  child: Text(
                                    'Update'.tr,
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: size.width,
                          height: size.height,
                          child: Obx(
                            () => editProfileController.files.isEmpty
                                ? Center(
                                    child: SizedBox(
                                      width: size.width * 0.8,
                                      height: size.height * 0.05,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                        ),
                                        onPressed: () {
                                          showAdaptiveActionSheet(
                                            context: context,
                                            title: const Text('share Image'),
                                            androidBorderRadius: 30,
                                            actions: <BottomSheetAction>[
                                              BottomSheetAction(
                                                  title: const Text(
                                                    'Gallery',
                                                    style:
                                                        TextStyle(fontSize: 14),
                                                  ),
                                                  onPressed: (context) {
                                                    editProfileController
                                                        .uploadImages();
                                                  }),
                                              BottomSheetAction(
                                                  title: const Text(
                                                    'Take Picture',
                                                    style:
                                                        TextStyle(fontSize: 14),
                                                  ),
                                                  onPressed: (context) {
                                                    editProfileController
                                                        .uploadImages2();
                                                  }),
                                            ],
                                            cancelAction: CancelAction(
                                                title: const Text(
                                                    'Cancel')), // onPressed parameter is optional by default will dismiss the ActionSheet
                                          );
                                        },
                                        child: Center(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              const Icon(
                                                Iconsax.gallery,
                                                color: Colors.black,
                                              ),
                                              const SizedBox.square(
                                                  dimension: 15),
                                              Text(
                                                'UPLOAD IMAGES'.tr,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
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
                                          itemCount: editProfileController
                                                  .files.length +
                                              1,
                                          itemBuilder:
                                              (BuildContext ctx, index) {
                                            return index !=
                                                    editProfileController
                                                        .files.length
                                                ? Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6,
                                                        vertical: 4),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                      child: Image.file(
                                                        editProfileController
                                                            .files[index],
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                  )
                                                : Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6,
                                                        vertical: 4),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        showAdaptiveActionSheet(
                                                          context: context,
                                                          title: const Text(
                                                              'share Image'),
                                                          androidBorderRadius:
                                                              30,
                                                          actions: <BottomSheetAction>[
                                                            BottomSheetAction(
                                                                title:
                                                                    const Text(
                                                                  'Gallery',
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          14),
                                                                ),
                                                                onPressed:
                                                                    (context) {
                                                                  editProfileController
                                                                      .uploadImages();
                                                                }),
                                                            BottomSheetAction(
                                                                title:
                                                                    const Text(
                                                                  'Take Picture',
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          14),
                                                                ),
                                                                onPressed:
                                                                    (context) {
                                                                  editProfileController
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
                                                                BorderRadius
                                                                    .circular(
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
                                      const SizedBox.square(dimension: 20),
                                      SizedBox(
                                        width: size.width * 0.8,
                                        height: size.height * 0.05,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                          ),
                                          onPressed: () {
                                            editProfileController
                                                .updateProfileData();
                                          },
                                          child: Center(
                                            child: Text(
                                              'UPDATE PROFILE'.tr,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        )
                      ],
                    ),
                  ),
                )),
              ),
      ),
    );
  }
}
