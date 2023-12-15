import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/room_controller.dart';
import 'package:cyarty/views/room_chat/room_chat.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';

class RoomPage extends StatefulWidget {
  const RoomPage({super.key});

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  final roomController = Get.put(RoomController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
        backgroundColor: scaffoldBackgroundColor,
        drawer: const CustomDrawer(
          active: 'Home',
        ),
        body: Obx(
          () => roomController.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(color: secondaryColor),
                )
              : SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          const TopBar(),
                          const SizedBox.square(dimension: 25),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15)),
                              height: size.height * 0.05,
                              child: TextFormField(
                                onChanged: (value) {
                                  print(value);
                                  roomController.filterRoom(value);
                                },
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  fillColor: Colors.white,
                                  hintText: 'Search',
                                  prefixIcon: Icon(
                                    // ignore: deprecated_member_use
                                    FontAwesomeIcons.search,
                                    size: 18,
                                    color: Colors.grey,
                                  ),
                                  labelStyle: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox.square(dimension: 10),
                          SizedBox(
                            width: size.width,
                            child: ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      Get.to(() => RoomChatPage(
                                            room: roomController.rooms[index],
                                          ));
                                    },
                                    child: Container(
                                      height: size.height * 0.085,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                      ),
                                      padding: const EdgeInsets.all(8),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              SizedBox(
                                                height: 80,
                                                width: 80,
                                                child: Image.asset(
                                                  'assets/images/user.png',
                                                ),
                                              ),
                                              const SizedBox.square(
                                                dimension: 10,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    roomController
                                                        .rooms[index].userName
                                                        .toString()
                                                        .toUpperCase(),
                                                    style: const TextStyle(
                                                        color: secondaryColor,
                                                        fontSize: 14),
                                                  ),
                                                  const SizedBox.square(
                                                    dimension: 10,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  QuickAlert.show(
                                                    context: context,
                                                    type:
                                                        QuickAlertType.confirm,
                                                    title: '',
                                                    text: 'delete_room'.tr,
                                                    confirmBtnText: 'yes'.tr,
                                                    cancelBtnText: 'no'.tr,
                                                    confirmBtnColor:
                                                        Colors.green,
                                                    onConfirmBtnTap: () {
                                                      roomController.deleteRoom(
                                                          roomController
                                                              .rooms[index]
                                                              .roomID,
                                                          index);
                                                    },
                                                  );
                                                },
                                                child: const Icon(
                                                  FontAwesomeIcons.trash,
                                                  color: Colors.redAccent,
                                                  size: 18,
                                                ),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) {
                                  return const SizedBox.square(dimension: 10);
                                },
                                itemCount: roomController.rooms.length),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
        ));
  }
}
