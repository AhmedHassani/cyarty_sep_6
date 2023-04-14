import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/model/response/services.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ServiceDetail extends StatelessWidget {
  final Services service;

  const ServiceDetail({super.key, required this.service});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      drawer: CustomDrawer(
        active: 'Services',
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(size.height * 0.015),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopBar(),
              Gap(size.height * 0.025),
              Text(
                service.name,
                style: TextStyle(
                  fontSize: size.height * 0.018,
                  color: const Color(0xff004ABC),
                ),
              ),
              Expanded(
                flex: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: CarouselSlider(
                    items: service.images
                        .map(
                          (e) => FittedBox(
                            fit: BoxFit.fill,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: e.image_path == null ||
                                      e.image_path!.contains('png') ||
                                      e.image_path!.contains('jpg') ||
                                      e.image_path!.contains('jpeg')
                                  ? CachedNetworkImage(
                                      imageUrl: getImage(
                                        e.image_path!,
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                  : SizedBox(
                                      width: size.width,
                                      child: Image.asset(
                                        'assets/images/car_parts.png',
                                        fit: BoxFit.fill,
                                        width: size.width,
                                      ),
                                    ),
                            ),
                          ),
                        )
                        .toList(),
                    options: CarouselOptions(
                      viewportFraction: 1.0,
                      aspectRatio: 1.5,
                      autoPlay: true,
                    ),
                  ),
                ),
              ),
              Expanded(
                  flex: 1,
                  child: Wrap(
                    runSpacing: 5,
                    children: [
                      Container(
                        width: size.width * 0.3,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xffEFF3F8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          service.service_type.name,
                          style: TextStyle(
                            fontSize: size.height * 0.012,
                            color: const Color(0xff004ABC),
                          ),
                        ),
                      ),
                      Container(
                        width: size.width * 0.3,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xffEFF3F8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          service.governorate.name,
                          style: TextStyle(
                            fontSize: size.height * 0.012,
                            color: const Color(0xff004ABC),
                          ),
                        ),
                      ),
                      Container(
                        width: size.width * 0.3,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xffEFF3F8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          service.city.name,
                          style: TextStyle(
                            fontSize: size.height * 0.012,
                            color: const Color(0xff004ABC),
                          ),
                        ),
                      ),
                      Container(
                        width: size.width * 0.3,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xffEFF3F8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          service.phone,
                          style: TextStyle(
                            fontSize: size.height * 0.012,
                            color: const Color(0xff004ABC),
                          ),
                        ),
                      ),
                    ],
                  )),
              Expanded(
                flex: 3,
                child: Text(
                  service.description ?? '',
                  textAlign: TextAlign.justify,
                  maxLines: 8,
                  overflow: TextOverflow.fade,
                  style: TextStyle(
                    fontSize: size.height * 0.016,
                    color: Colors.grey,
                  ),
                ),
              ),
              // SizedBox(
              //   width: size.width,
              //   height: size.height * 0.04,
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       shape: RoundedRectangleBorder(
              //           borderRadius: BorderRadius.circular(20)),
              //       backgroundColor: const Color(
              //         0xff004ABC,
              //       ),
              //     ),
              //     onPressed: () {
              //       Get.to(() => ItemsScreen(id: service.id));
              //     },
              //     child: const Text(
              //       "EXPLORE ITEMS",
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
