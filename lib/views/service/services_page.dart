import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/services_model.dart";
import "package:cyarty/pagination/pagination_model.dart";
import "package:cyarty/repository/services_repository.dart";
import "package:cyarty/views/posts/component/posts_category.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "../service_details/service_detail.dart";

class ServicesPage extends HookConsumerWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = useState(CategoryType.all);

    final pagingController = usePagingController<ServicesModel>(
      listen: (page) async => PaginationModel(
        data: await ServicesRepository.instance.getAll(),
      ),
    );

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.services),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CategoryPicker(
              value: category.value,
              onChanged: category.update,
            ),
            SizedBox(
              height: 275,
              child: PagedListView<int, ServicesModel>.separated(
                pagingController: pagingController,
                scrollDirection: Axis.horizontal,
                separatorBuilder: (context, index) {
                  return const SizedBox(width: 10);
                },
                builderDelegate: defaultPagedChildBuilderDelegate(
                  context,
                  itemBuilder: (context, item, index) {
                    return ServiceTile(service: item);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  const ServiceTile({
    super.key,
    required this.service,
  });

  final ServicesModel service;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return InkWell(
      onTap: () {
        showModalBottomSheet(
          builder: (BuildContext context) {
            return SafeArea(
              child: Container(
                padding: const EdgeInsets.all(8),
                height: size.height * 0.3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox.square(
                      dimension: size.height * 0.02,
                    ),
                    Text(
                      service.name,
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                      style: TextStyle(
                        fontSize: size.height * 0.015,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox.square(
                      dimension: size.height * 0.02,
                    ),
                    Text(
                      service.description ?? "",
                      maxLines: 3,
                      overflow: TextOverflow.fade,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: size.height * 0.012,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox.square(
                      dimension: size.height * 0.02,
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(
                            8,
                          ),
                          width: size.width * 0.35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              15,
                            ),
                            color: const Color(
                              0xffEFF3F8,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              service.serviceType.name,
                              style: TextStyle(
                                fontSize: size.height * 0.012,
                              ),
                            ),
                          ),
                        ),
                        SizedBox.square(
                          dimension: size.height * 0.012,
                        ),
                        Container(
                          padding: const EdgeInsets.all(
                            8,
                          ),
                          width: size.width * 0.35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              15,
                            ),
                            color: const Color(
                              0xffEFF3F8,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              service.phone,
                              style: TextStyle(
                                fontSize: size.height * 0.012,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox.square(
                      dimension: size.height * 0.03,
                    ),
                    Center(
                      child: SizedBox(
                        height: size.height * 0.04,
                        width: size.width * 0.8,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                20,
                              ),
                            ),
                            backgroundColor: const Color(
                              0xff004ABC,
                            ),
                          ),
                          onPressed: () {
                            Get.off(
                              () => ServiceDetail(
                                service: service,
                              ),
                            );
                          },
                          child: Text(
                            "Read More",
                            style: TextStyle(
                              fontSize: size.height * 0.014,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          context: context,
        );
      },
      child: AspectRatio(
        aspectRatio: 1 / 1,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: size.height * 0.32,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: FittedBox(
                    fit: BoxFit.fill,
                    child: service.images.isNotEmpty
                        ? CachedNetworkImage(
                            imageUrl: service.images.first.imagePath,
                            fit: BoxFit.cover,
                            fadeInDuration: const Duration(seconds: 1),
                            errorWidget: (context, url, error) {
                              return Image.asset(
                                "assets/images/car_parts.png",
                                fit: BoxFit.cover,
                              );
                            },
                          )
                        : Image.asset(
                            "assets/images/car_parts.png",
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 32.0),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: LayoutBuilder(
                  builder: (context, constraint) {
                    return Container(
                      width: constraint.maxWidth * 0.7,
                      height: constraint.maxHeight * 0.17,
                      color: primaryColor,
                      child: Center(
                        child: Text(
                          service.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: size.height * 0.013,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
