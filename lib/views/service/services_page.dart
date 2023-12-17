import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/services_model.dart";
import "package:cyarty/pagination/pagination_model.dart";
import "package:cyarty/repository/services_repository.dart";
import "package:cyarty/views/comment/post_details_page.dart";
import "package:cyarty/views/posts/component/posts_category.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "../service_details/service_details_page.dart";

class ServicesPage extends HookConsumerWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = useState(CategoryType.all);

    final pagingController = usePagingController<ServiceDetailsModel>(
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
              child: PagedListView<int, ServiceDetailsModel>.separated(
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

  final ServiceDetailsModel service;

  @override
  Widget build(BuildContext context) {
    final image = service.images.firstOrNull;

    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () {
        showModalBottomSheet(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 48.0,
              ),
              child: ColumnPadded(
                gap: 24,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    service.name,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (service.description != null &&
                      service.description!.isNotEmpty)
                    Text(
                      service.description!,
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  Wrap(
                    runSpacing: 4,
                    spacing: 4,
                    children: [
                      DataChip(
                        labelText: service.serviceType.name,
                      ),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: DataChip(
                          labelText: service.phone,
                        ),
                      ),
                    ],
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                      ),
                      backgroundColor: colorScheme.secondary,
                      foregroundColor: colorScheme.onSecondary,
                    ),
                    onPressed: () {
                      Get.off(
                        () => ServiceDetailsPage(service: service),
                      );
                    },
                    child: Text(
                      context.l10n.readMore,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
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
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: image == null
                      ? Assets.images.carParts.image(fit: BoxFit.cover)
                      : CachedNetworkImage(
                          imageUrl: image.imageURL,
                          fit: BoxFit.cover,
                          fadeInDuration: const Duration(seconds: 1),
                          errorWidget: (context, url, error) {
                            return Assets.images.carParts.image(
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: FractionallySizedBox(
                widthFactor: 75 / 100,
                child: Container(
                  color: colorScheme.primary,
                  padding: const EdgeInsets.all(18.0),
                  alignment: Alignment.center,
                  child: Text(
                    service.name,
                    style: TextStyle(
                      color: colorScheme.onPrimary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
