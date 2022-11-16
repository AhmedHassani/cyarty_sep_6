import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:cyarty/controller/profile_controller.dart';
import 'package:cyarty/model/response/city.dart';
import 'package:cyarty/model/response/governante.dart';
import 'package:cyarty/model/response/service_type.dart';
import 'package:cyarty/model/response/user.dart';
import 'package:cyarty/views/widgets/input.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ProfilePage extends StatelessWidget {
  final User user;
  FocusNode nameNode = FocusNode();
  FocusNode emailNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode serviceNode = FocusNode();
  FocusNode addressNode = FocusNode();
  FocusNode descriptionNode = FocusNode();

  ProfilePage({super.key, required this.user});
  @override
  Widget build(BuildContext context) {
    ProfileController profileController =
        Get.put<ProfileController>(ProfileController(user));

    final size = MediaQuery.of(context).size;
    LoginController loginController = Get.find<LoginController>();
    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Obx(
            () => !profileController.isLoading.value
                ? SizedBox(
                    width: size.width,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IndexedStack(
                          index: profileController.active.value,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TopBar(),
                                Gap(20),
                                const Text(
                                  'WELCOME \nTO',
                                  style: TextStyle(
                                    fontSize: 25,
                                    color: Color(0xff004ABC),
                                  ),
                                ),
                                const Gap(10),
                                Text(
                                  user.name!,
                                  style: const TextStyle(
                                      fontSize: 16, color: Color(0xff999999)),
                                ),
                                const Divider(
                                  thickness: 1,
                                  color: Color(0xff707070),
                                ),
                                const Gap(10),
                                CustomInput(
                                  iconData: Iconsax.user,
                                  hint: 'FullName',
                                  myFunction: (String? z) {
                                    if (z!.length < 4) {
                                      return "Full Name should be at least 3 char";
                                    }
                                    return null;
                                  },
                                  node: nameNode,
                                  textEditingController: profileController
                                      .fullNameProfileController.value,
                                ),
                                const Gap(10),
                                CustomInput(
                                  iconData: Iconsax.mobile,
                                  hint: 'Phone',
                                  myFunction: (String? z) {
                                    if (GetUtils.isEmail(z!)) {
                                      return "incorrect email format";
                                    }
                                    return null;
                                  },
                                  node: phoneNode,
                                  textEditingController:
                                      profileController.phoneController.value,
                                ),
                                const Gap(10),
                                DropdownSearch<ServiceType>(
                                  items: profileController.serviceTypes,
                                  dropdownBuilder: (context, selectedItem) {
                                    return Text(
                                      selectedItem?.name ?? 'Field',
                                      style: TextStyle(color: Colors.grey),
                                    );
                                  },
                                  itemAsString: (item) => item.name,
                                  onChanged: profileController.setServiceType,
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
                                    baseStyle:
                                        const TextStyle(color: Colors.grey),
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
                                ),
                                const Gap(10),
                                CustomInput(
                                  iconData: Iconsax.category_2,
                                  hint: 'Service Name',
                                  myFunction: (String? z) {
                                    if (GetUtils.isEmail(z!)) {
                                      return "incorrect email format";
                                    }
                                    return null;
                                  },
                                  node: serviceNode,
                                  textEditingController:
                                      profileController.serviceController.value,
                                ),
                                const Gap(10),
                                DropdownSearch<Governorate>(
                                  items: profileController.governorates,
                                  dropdownBuilder: (context, selectedItem) {
                                    return Text(
                                      selectedItem?.name ?? 'Governorate',
                                      style: TextStyle(color: Colors.grey),
                                    );
                                  },
                                  itemAsString: (item) => item.name,
                                  onChanged: profileController.setCity,
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
                                    baseStyle:
                                        const TextStyle(color: Colors.grey),
                                    dropdownSearchDecoration: InputDecoration(
                                      hintText: "Governorate",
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
                                DropdownSearch<City>(
                                  items: profileController.city,
                                  dropdownBuilder: (context, selectedItem) {
                                    return Text(
                                      selectedItem?.name ?? 'City',
                                      style: TextStyle(color: Colors.grey),
                                    );
                                  },
                                  itemAsString: (item) => item.name,
                                  onChanged: profileController.setServiceCity,
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
                                    baseStyle:
                                        const TextStyle(color: Colors.grey),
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
                                ),
                                const Gap(10),
                                CustomInput(
                                  iconData: Iconsax.location,
                                  hint: 'Address',
                                  myFunction: (String? z) {
                                    if (GetUtils.isEmail(z!)) {
                                      return "incorrect email format";
                                    }
                                    return null;
                                  },
                                  node: addressNode,
                                  textEditingController:
                                      profileController.addressController.value,
                                ),
                                const Gap(10),
                                CustomInput(
                                  iconData: Iconsax.user_octagon,
                                  hint: 'Description',
                                  myFunction: (String? z) {
                                    if (GetUtils.isEmail(z!)) {
                                      return "incorrect email format";
                                    }
                                    return null;
                                  },
                                  node: descriptionNode,
                                  textEditingController: profileController
                                      .descriptionController.value,
                                ),
                                const Gap(10),
                                SizedBox(
                                  width: size.width,
                                  height: size.height * 0.055,
                                  child: ElevatedButton(
                                    style: btnStyle,
                                    onPressed: () {
                                      if (profileController
                                              .fullNameProfileController
                                              .value
                                              .text
                                              .length <
                                          5) {
                                        showError(
                                            'يرجى ادخال الاسم بصورة كاملة !');
                                      } else if (profileController
                                              .phoneController
                                              .value
                                              .text
                                              .length <
                                          10) {
                                        showError(
                                            'يرجى ادخال رقم الهاتف بلصيغة الاتية +9647700000000');
                                      } else if (profileController
                                              .activeServiceType.value ==
                                          0) {
                                        showError('يرجى اختيار نوع الخدمة');
                                      } else if (profileController
                                              .activeServiceGovernante.value ==
                                          0) {
                                        showError('يرجى اختيار محافظة للخدمة');
                                      } else if (profileController
                                              .activeServiceCity.value ==
                                          0) {
                                        showError('يرجى اختيار مدينة للخدمة');
                                      } else if (profileController
                                              .serviceController
                                              .value
                                              .text
                                              .length <
                                          5) {
                                        showError(
                                            'يرجى ادخال اسم الخدمة بصورة كاملة ');
                                      } else {
                                        profileController.updateActive(
                                            profileController.active.value++);
                                      }
                                    },
                                    child: const Text(
                                      'Update',
                                      style: TextStyle(
                                          fontSize: 16, color: Colors.black),
                                    ),
                                  ),
                                ),
                                const Gap(15),
                              ],
                            ),
                            Container(
                              height: size.height,
                              width: size.width,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                      "Add Your Service Image \nyou can add  more than one Image"),
                                  Gap(20),
                                  Center(
                                    child: GestureDetector(
                                      onTap: () {
                                        profileController.uploadImages();
                                      },
                                      child: Container(
                                        width: size.width * 0.5,
                                        height: size.height * 0.3,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: const Icon(
                                          Iconsax.video_add,
                                          size: 36,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const Gap(20),
                                  SizedBox(
                                    width: size.width,
                                    height: size.height * 0.055,
                                    child: ElevatedButton(
                                      style: btnStyle,
                                      onPressed: () {
                                        profileController.updateProfile();
                                      },
                                      child: const Text(
                                        'Update',
                                        style: TextStyle(
                                            fontSize: 16, color: Colors.black),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )
                          ]),
                    ),
                  )
                : const Center(
                    child: CircularProgressIndicator(),
                  ),
          ),
        ),
      ),
    );
  }
}
