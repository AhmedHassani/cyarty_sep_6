import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';

import 'package:cyarty/model/response/news_item.dart';
import 'package:gap/gap.dart';

class NewsDetail extends StatelessWidget {
  NewsItem newsItem;
  NewsDetail({
    Key? key,
    required this.newsItem,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: CustomDrawer(
        active: 'Home',
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopBar(),
              const Gap(10),
              newsItem.images!.isNotEmpty
                  ? Expanded(
                      flex: 2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: CarouselSlider(
                          items: newsItem.images!
                              .map(
                                (e) => FittedBox(
                                  fit: BoxFit.fill,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: e.imagePath == null ||
                                            e.imagePath!.contains('png') ||
                                            e.imagePath!.contains('jpg') ||
                                            e.imagePath!.contains('jpeg')
                                        ? CachedNetworkImage(
                                            imageUrl: getImage(
                                              e.imagePath!,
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
                    )
                  : Container(),
              const Gap(10),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          newsItem.title!,
                          style: const TextStyle(
                              fontSize: 14, color: secondaryColor),
                        ),
                        Text(
                          outputFormat
                              .format(DateTime.parse(newsItem.publishedAt!)),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const Gap(10),
                    Text(
                      newsItem.content!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
