import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/login_controller.dart";
import "package:cyarty/controller/profile_controller.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/model/response/city.dart";
import "package:cyarty/model/response/governorate.dart";
import "package:cyarty/model/response/service_type.dart";
import "package:cyarty/views/widgets/input.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";
import "package:iconsax/iconsax.dart";

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final nameNode = FocusNode();

  final emailNode = FocusNode();

  final phoneNode = FocusNode();

  final serviceNode = FocusNode();

  final addressNode = FocusNode();

  final descriptionNode = FocusNode();

  final users = Get.find<Box>(tag: userTag);

  @override
  Widget build(BuildContext context) {
    UserResult userResult = users.get("user");
    ProfileController profileController =
        Get.put<ProfileController>(ProfileController());

    final size = MediaQuery.sizeOf(context);
    LoginController loginController = Get.find<LoginController>();
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: SafeArea(
        child: Obx(
          () => loginController.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(color: secondaryColor),
                )
              : SingleChildScrollView(
                  child: SizedBox(
                    width: size.width,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IndexedStack(
                        index: profileController.active.value,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset("assets/images/cyarty_logo.png"),
                              const SizedBox.square(dimension: 20),
                              Text(
                                "WELCOME \nTO".tr,
                                style: const TextStyle(
                                  fontSize: 25,
                                  color: Color(0xff004ABC),
                                ),
                              ),
                              const SizedBox.square(dimension: 10),
                              Text(
                                userResult.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff999999),
                                ),
                              ),
                              const Divider(
                                thickness: 1,
                                color: Color(0xff707070),
                              ),
                              const SizedBox.square(dimension: 10),
                              CustomInput(
                                iconData: Iconsax.user,
                                hint: "FULLNAME".tr,
                                myFunction: (String? z) {
                                  if (z!.length < 4) {
                                    return "full name should not be empty".tr;
                                  }
                                  return null;
                                },
                                node: nameNode,
                                textEditingController: profileController
                                    .fullNameProfileController.value,
                              ),
                              const SizedBox.square(dimension: 10),
                              CustomInput(
                                iconData: Iconsax.mobile,
                                hint: "PHONE NUMBER".tr,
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
                              const SizedBox.square(dimension: 10),
                              DropdownSearch<ServiceType>(
                                items: profileController.serviceTypes,
                                dropdownBuilder: (context, selectedItem) {
                                  return Text(
                                    selectedItem?.name ?? "Field".tr,
                                    style: const TextStyle(color: Colors.grey),
                                  );
                                },
                                itemAsString: (item) => item.name,
                                onChanged: profileController.setServiceType,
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
                              const SizedBox.square(dimension: 10),
                              CustomInput(
                                iconData: Iconsax.category_2,
                                hint: "Service Name".tr,
                                myFunction: (String? z) {
                                  if (z!.isEmpty) {
                                    return "";
                                  }
                                  return null;
                                },
                                node: serviceNode,
                                textEditingController:
                                    profileController.serviceController.value,
                              ),
                              const SizedBox.square(dimension: 10),
                              DropdownSearch<Governorate>(
                                items: profileController.governorates,
                                dropdownBuilder: (context, selectedItem) {
                                  return Text(
                                    selectedItem?.name ?? "Governorate".tr,
                                    style: const TextStyle(color: Colors.grey),
                                  );
                                },
                                itemAsString: (item) => item.name,
                                onChanged: profileController.setCity,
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
                              const SizedBox.square(dimension: 10),
                              DropdownSearch<City>(
                                items: profileController.city,
                                dropdownBuilder: (context, selectedItem) {
                                  return Text(
                                    selectedItem?.name ?? "City".tr,
                                    style: const TextStyle(color: Colors.grey),
                                  );
                                },
                                itemAsString: (item) => item.name,
                                onChanged: profileController.setServiceCity,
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
                              const SizedBox.square(dimension: 10),
                              CustomInput(
                                iconData: Iconsax.location,
                                hint: "Address".tr,
                                myFunction: (String? z) {
                                  if (GetUtils.isEmail(z!)) {
                                    return "";
                                  }
                                  return null;
                                },
                                node: addressNode,
                                textEditingController:
                                    profileController.addressController.value,
                              ),
                              const SizedBox.square(dimension: 10),
                              CustomInput(
                                iconData: Iconsax.user_octagon,
                                hint: "Description".tr,
                                myFunction: (String? z) {
                                  if (GetUtils.isEmail(z!)) {
                                    return "";
                                  }
                                  return null;
                                },
                                node: descriptionNode,
                                textEditingController: profileController
                                    .descriptionController.value,
                              ),
                              const SizedBox.square(dimension: 10),
                              SizedBox(
                                width: size.width,
                                height: size.height * 0.055,
                                child: ElevatedButton(
                                  style: buttonStyle,
                                  onPressed: () {
                                    if (profileController
                                            .fullNameProfileController
                                            .value
                                            .text
                                            .length <
                                        5) {
                                      showError(
                                        context: context,
                                        message:
                                            "full name should not be empty".tr,
                                      );
                                    } else if (profileController
                                            .phoneController.value.text.length <
                                        10) {
                                      showError(
                                        context: context,
                                        message:
                                            "phone number should be at least 10 number"
                                                .tr,
                                      );
                                    } else if (profileController
                                            .activeServiceType.value ==
                                        0) {
                                      showError(
                                        context: context,
                                        message: "select service type".tr,
                                      );
                                    } else if (profileController
                                            .activeServiceGovernorate.value ==
                                        0) {
                                      showError(
                                        context: context,
                                        message: "select Governante".tr,
                                      );
                                    } else if (profileController
                                            .activeServiceCity.value ==
                                        0) {
                                      // City
                                      showError(
                                        context: context,
                                        message: "select City".tr,
                                      );
                                    } else if (profileController
                                            .serviceController
                                            .value
                                            .text
                                            .length <
                                        5) {
                                      showError(
                                        context: context,
                                        message: "service_name".tr,
                                      );
                                    } else {
                                      profileController.updateActive(
                                        context,
                                        profileController.active.value++,
                                      );
                                    }
                                  },
                                  child: Text(
                                    "UPDATE PROFILE".tr,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox.square(dimension: 15),
                            ],
                          ),
                          SizedBox(
                            width: size.width,
                            height: size.height,
                            child: Obx(
                              () => profileController.files.isEmpty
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
                                              title: const Text("share Image"),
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
                                                    profileController
                                                        .uploadImages();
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
                                                    profileController
                                                        .uploadImages2();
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
                                                  dimension: 15,
                                                ),
                                                Text(
                                                  "UPLOAD IMAGES".tr,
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
                                            itemCount:
                                                profileController.files.length +
                                                    1,
                                            itemBuilder:
                                                (BuildContext ctx, index) {
                                              return index !=
                                                      profileController
                                                          .files.length
                                                  ? Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                        horizontal: 6,
                                                        vertical: 4,
                                                      ),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        child: Image.file(
                                                          profileController
                                                              .files[index],
                                                          fit: BoxFit.fill,
                                                        ),
                                                      ),
                                                    )
                                                  : Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                        horizontal: 6,
                                                        vertical: 4,
                                                      ),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          showAdaptiveActionSheet(
                                                            context: context,
                                                            title: const Text(
                                                              "share Image",
                                                            ),
                                                            androidBorderRadius:
                                                                30,
                                                            actions: <BottomSheetAction>[
                                                              BottomSheetAction(
                                                                title:
                                                                    const Text(
                                                                  "Gallery",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        14,
                                                                  ),
                                                                ),
                                                                onPressed:
                                                                    (context) {
                                                                  profileController
                                                                      .uploadImages();
                                                                },
                                                              ),
                                                              BottomSheetAction(
                                                                title:
                                                                    const Text(
                                                                  "Take Picture",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        14,
                                                                  ),
                                                                ),
                                                                onPressed:
                                                                    (context) {
                                                                  profileController
                                                                      .uploadImages2();
                                                                },
                                                              ),
                                                            ],
                                                            cancelAction:
                                                                CancelAction(
                                                              title: const Text(
                                                                "Cancel",
                                                              ),
                                                            ), // onPressed parameter is optional by default will dismiss the ActionSheet
                                                          );
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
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
                                              profileController.updateProfile(
                                                context,
                                              );
                                            },
                                            child: Center(
                                              child: Text(
                                                "UPDATE PROFILE".tr,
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
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
