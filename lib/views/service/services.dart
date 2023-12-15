import 'package:cached_network_image/cached_network_image.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/services_controller.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../service_details/service_detail.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  final servicesController = Get.put(ServicesController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      drawer: const Drawer(
          child: CustomDrawer(
              active: "Services") // Populate the Drawer in the next step.
          ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TopBar(),
                  const SizedBox.square(dimension: 10),
                  Obx(() => SizedBox(
                        height: size.height * 0.06,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: servicesController.categories.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                                onTap: () {
                                  servicesController.setFilter(
                                      servicesController.categories[index]);
                                },
                                child: Obx(
                                  () => Container(
                                    margin: const EdgeInsets.all(8),
                                    padding: EdgeInsets.all(size.height * 0.01),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: servicesController.filter.value ==
                                              servicesController
                                                  .categories[index]
                                          ? const Color(0xff004ABC)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      servicesController.categories[index].tr,
                                      style: TextStyle(
                                          fontSize: size.height * 0.012,
                                          color:
                                              servicesController.filter.value ==
                                                      servicesController
                                                          .categories[index]
                                                  ? Colors.white
                                                  : Colors.black),
                                    ),
                                  ),
                                ));
                          },
                        ),
                      )),
                  Center(
                    child: Obx(() => SizedBox(
                          height: size.height * 0.32,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: servicesController.services.length,
                            itemBuilder: (context, int index) {
                              return GestureDetector(
                                onTap: () {
                                  //Here

                                  showModalBottomSheet(
                                      builder: (BuildContext context) {
                                        return SafeArea(
                                          child: Container(
                                            padding: const EdgeInsets.all(8),
                                            height: size.height * 0.3,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox.square(
                                                    dimension:
                                                        size.height * 0.02),
                                                Text(
                                                  servicesController
                                                      .services[index].name,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.fade,
                                                  style: TextStyle(
                                                    fontSize:
                                                        size.height * 0.015,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox.square(
                                                    dimension:
                                                        size.height * 0.02),
                                                Text(
                                                  servicesController
                                                          .services[index]
                                                          .description ??
                                                      '',
                                                  maxLines: 3,
                                                  overflow: TextOverflow.fade,
                                                  style: TextStyle(
                                                    color: Colors.grey,
                                                    fontSize:
                                                        size.height * 0.012,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox.square(
                                                    dimension:
                                                        size.height * 0.02),
                                                Row(
                                                  children: [
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      width: size.width * 0.35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15),
                                                        color: const Color(
                                                          0xffEFF3F8,
                                                        ),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          servicesController
                                                              .services[index]
                                                              .serviceType
                                                              .name,
                                                          style: TextStyle(
                                                            fontSize:
                                                                size.height *
                                                                    0.012,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox.square(
                                                        dimension: size.height *
                                                            0.012),
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      width: size.width * 0.35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15),
                                                        color: const Color(
                                                          0xffEFF3F8,
                                                        ),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          servicesController
                                                              .services[index]
                                                              .phone,
                                                          style: TextStyle(
                                                            fontSize:
                                                                size.height *
                                                                    0.012,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox.square(
                                                    dimension:
                                                        size.height * 0.03),
                                                Center(
                                                  child: SizedBox(
                                                    height: size.height * 0.04,
                                                    width: size.width * 0.8,
                                                    child: ElevatedButton(
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20)),
                                                        backgroundColor:
                                                            const Color(
                                                          0xff004ABC,
                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        Get.off(
                                                          () => ServiceDetail(
                                                            service:
                                                                servicesController
                                                                        .services[
                                                                    index],
                                                          ),
                                                        );
                                                      },
                                                      child: Text(
                                                        "Read More",
                                                        style: TextStyle(
                                                          fontSize:
                                                              size.height *
                                                                  0.014,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      context: context);
                                },
                                child: SizedBox(
                                  height: size.height * 0.32,
                                  width: size.width * 0.6,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: SizedBox(
                                          height: size.height * 0.32,
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            child: FittedBox(
                                              fit: BoxFit.fill,
                                              child: servicesController
                                                      .services[index]
                                                      .images
                                                      .isNotEmpty
                                                  ? CachedNetworkImage(
                                                      imageUrl: getImage(
                                                        servicesController
                                                            .services[index]
                                                            .images
                                                            .first
                                                            .imagePath!,
                                                      ),
                                                      fit: BoxFit.cover,
                                                      fadeInDuration:
                                                          const Duration(
                                                              seconds: 1),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          Center(
                                                        child: Image.asset(
                                                          'assets/images/car_parts.png',
                                                          fit: BoxFit.fill,
                                                          width: size.width,
                                                        ),
                                                      ),
                                                    )
                                                  : Image.asset(
                                                      'assets/images/car_parts.png',
                                                      fit: BoxFit.fill,
                                                      width: size.width,
                                                    ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 32.0),
                                        child: Align(
                                          alignment: Alignment.bottomCenter,
                                          child: LayoutBuilder(
                                              builder: (context, constraint) {
                                            return Container(
                                              width: constraint.maxWidth * 0.7,
                                              height:
                                                  constraint.maxHeight * 0.17,
                                              color: const Color(0xff252B32),
                                              child: Center(
                                                child: Text(
                                                  servicesController
                                                      .services[index].name,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        size.height * 0.013,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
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
