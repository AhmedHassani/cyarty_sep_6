import "package:cached_network_image/cached_network_image.dart";
import "package:carousel_slider/carousel_slider.dart";
import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/comments/post_details_page.dart';
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter/services.dart";
import "package:gap/gap.dart";

@RoutePage()
class ServiceDetailsPage extends StatelessWidget {
  const ServiceDetailsPage({
    super.key,
    required this.service,
  });

  final ServiceDetailsModel service;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.services),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ColumnSeparated(
          separatorBuilder: (_) => const Gap(24.0),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              service.name,
              style: TextStyle(
                fontSize: 16,
                color: colorScheme.secondary,
              ),
            ),
            CarouselSlider(
              options: CarouselOptions(
                viewportFraction: 1,
                aspectRatio: 3 / 2,
                autoPlay: service.images.length > 1,
              ),
              items: [
                if (service.images.isEmpty)
                  Assets.images.carParts.image(
                    fit: BoxFit.fitHeight,
                  ),
                for (final image in service.images)
                  if (validImageExtension(image.imagePath))
                    CachedNetworkImage(
                      imageUrl: ApiClient.getFullImageURL(image.imagePath),
                      fit: BoxFit.cover,
                    )
                  else
                    Assets.images.carParts.image(
                      fit: BoxFit.cover,
                    ),
              ],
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
            Text(
              service.description ?? "",
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

bool validImageExtension(String image) {
  return image.endsWith("png") ||
      image.endsWith("jpg") ||
      image.endsWith("jpeg");
}
