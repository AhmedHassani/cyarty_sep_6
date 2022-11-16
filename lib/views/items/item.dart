import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/items_controller.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsScreen extends StatelessWidget {
  final int id;

  const ItemsScreen({super.key, required this.id});
  @override
  Widget build(BuildContext context) {
    ItemsController itemsController =
        Get.put<ItemsController>(ItemsController(id));
    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      drawer: CustomDrawer(
        active: 'Services',
      ),
      body: SafeArea(
        child: Center(
          child: Obx(
            () => itemsController.isLoading.value
                ? CircularProgressIndicator(
                    color: secondaryColor,
                  )
                : Visibility(
                    visible: itemsController.itemModel.value.data != null,
                    child: Text(
                      itemsController.itemModel.value.data!.length.toString(),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
