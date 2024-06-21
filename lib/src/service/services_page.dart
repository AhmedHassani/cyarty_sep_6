import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/comments/post_details_page.dart';
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter/services.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import 'services_repository.dart';

@RoutePage()
class ServicesPage extends HookConsumerWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = useState<CarPostType?>(null);

    final pagingController = usePagingController<ServiceDetailsModel>(
      listen: (page) => ref.read(servicesRepositoryProvider).getAll(
            page: page,
            perPage: ApiClient.perPage,
            filterBy: "service_type_id",
            filterValue: category.value?.toJson(),
          ),
    );

    return Scaffold(
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.services),
      body: RefreshIndicator(
        onRefresh: () async {
          return pagingController.refresh();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarPostPicker(
              optional: true,
              value: category.value,
              onChanged: (value) {
                category.update(value);
                pagingController.refresh();
              },
            ),
            Expanded(
              child: PagedGridView<int, ServiceDetailsModel>(
                pagingController: pagingController,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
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
              child: ColumnSeparated(
                separatorBuilder: (_) => const Gap(24),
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
                      DataChip(
                        labelText: service.governorate.name,
                      ),
                      DataChip(
                        labelText: service.city.name,
                      ),
                      InkWell(
                        onTap: () {
                          Clipboard.setData(
                            ClipboardData(text: service.phone),
                          );
                        },
                        child: DataChip(
                          labelText: service.phone,
                          textDirection: TextDirection.ltr,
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
                      context.router.push(
                        ServiceDetailsRoute(service: service),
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
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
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
