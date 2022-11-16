import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/services_controller.dart';
import 'package:cyarty/views/service_details/service_detail.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class ServicesPage extends StatelessWidget {
  ServicesController servicesController =
      Get.put<ServicesController>(ServicesController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffE8ECF0),
      drawer: Drawer(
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
                  TopBar(),
                  const Gap(10),
                  Obx(() => SizedBox(
                        height: size.height * 0.06,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: servicesController.categories.length,
                          itemBuilder: (context, index) {
                            return Container(
                                margin: const EdgeInsets.all(8),
                                padding: const EdgeInsets.all(8),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child:
                                    Text(servicesController.categories[index]));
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
                              return SizedBox(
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
                                                          .image_path!,
                                                    ),
                                                    fit: BoxFit.cover,
                                                    fadeInDuration:
                                                        const Duration(
                                                            seconds: 1),
                                                    errorWidget:
                                                        (context, url, error) =>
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

                                            // Image.network(
                                            //   getImage(
                                            //     servicesController
                                            //         .services[index]
                                            //         .images
                                            //         .first
                                            //         .image_path!,
                                            //   ),
                                            // ),
                                          ),

                                          // CarouselSlider(
                                          //   items: servicesController
                                          //       .services.first.images
                                          //       .map(
                                          //         (element) => FittedBox(
                                          //           fit: BoxFit.fill,
                                          //           child: ClipRRect(
                                          //             borderRadius:
                                          //                 BorderRadius.circular(
                                          //                     15),
                                          //             child: Image.network(
                                          //               getImage(
                                          //                 element.image_path!,
                                          //               ),
                                          //             ),
                                          //           ),
                                          //         ),
                                          //       )
                                          //       .toList(),
                                          //   options: CarouselOptions(
                                          //       height: size.height * 0.4,
                                          //       autoPlay: true,
                                          //       viewportFraction: 1.0,
                                          //       enlargeCenterPage: false,
                                          //       scrollPhysics:
                                          //           const NeverScrollableScrollPhysics()),
                                          // ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 32.0),
                                      child: Align(
                                        alignment: Alignment.bottomCenter,
                                        child: LayoutBuilder(
                                            builder: (context, constraint) {
                                          return GestureDetector(
                                            onTap: () {
                                              showBarModalBottomSheet(
                                                  builder:
                                                      (BuildContext context) {
                                                    return SafeArea(
                                                      child: Container(
                                                        padding:
                                                            EdgeInsets.all(8),
                                                        height:
                                                            size.height * 0.3,
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            const Gap(20),
                                                            Text(
                                                              servicesController
                                                                  .services[
                                                                      index]
                                                                  .name,
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .fade,
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                            const Gap(20),
                                                            Text(
                                                              servicesController
                                                                      .services[
                                                                          index]
                                                                      .description ??
                                                                  '',
                                                              maxLines: 3,
                                                              overflow:
                                                                  TextOverflow
                                                                      .fade,
                                                              style:
                                                                  const TextStyle(
                                                                color:
                                                                    Colors.grey,
                                                                fontSize: 11,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                            const Gap(20),
                                                            Row(
                                                              children: [
                                                                Container(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(8),
                                                                  width:
                                                                      size.width *
                                                                          0.35,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            15),
                                                                    color:
                                                                        const Color(
                                                                      0xffEFF3F8,
                                                                    ),
                                                                  ),
                                                                  child: Center(
                                                                    child: Text(
                                                                      servicesController
                                                                          .services[
                                                                              index]
                                                                          .service_type
                                                                          .name,
                                                                    ),
                                                                  ),
                                                                ),
                                                                const Gap(5),
                                                                Container(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(8),
                                                                  width:
                                                                      size.width *
                                                                          0.35,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            15),
                                                                    color:
                                                                        const Color(
                                                                      0xffEFF3F8,
                                                                    ),
                                                                  ),
                                                                  child: Center(
                                                                    child: Text(
                                                                      servicesController
                                                                          .services[
                                                                              index]
                                                                          .phone,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const Gap(30),
                                                            Center(
                                                              child: SizedBox(
                                                                height:
                                                                    size.height *
                                                                        0.04,
                                                                width:
                                                                    size.width *
                                                                        0.8,
                                                                child:
                                                                    ElevatedButton(
                                                                  style: ElevatedButton
                                                                      .styleFrom(
                                                                    shape: RoundedRectangleBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(20)),
                                                                    backgroundColor:
                                                                        const Color(
                                                                      0xff004ABC,
                                                                    ),
                                                                  ),
                                                                  onPressed:
                                                                      () {
                                                                    Get.off(
                                                                      () =>
                                                                          ServiceDetail(
                                                                        service:
                                                                            servicesController.services[index],
                                                                      ),
                                                                    );
                                                                  },
                                                                  child:
                                                                      const Text(
                                                                    "Read More",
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
                                            child: Container(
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
                                                    fontSize: 11,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        }),
                                      ),
                                    )
                                  ],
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
