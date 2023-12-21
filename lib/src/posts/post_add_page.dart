import "package:cyarty/common_lib.dart";

import "cars_for_rental_post_add_page.dart";
import "cars_for_sale_post_add_page.dart";
import 'road_assistant_post_add_page.dart';
import "spare_parts_post_add_page.dart";
import "workshop_post_add_page.dart";

class PostAddPage extends StatefulWidget {
  const PostAddPage({super.key});

  @override
  State<PostAddPage> createState() => _PostAddPageState();
}

class _PostAddPageState extends State<PostAddPage> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: ColumnPadded(
          gap: 16,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.l10n.whatDoYouWantToPost,
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.secondary,
              ),
            ),
            PostServiceTile(
              labelText: l10n.carsForSale,
              onTap: () {
                Navigator.of(context).pushRoute(
                  const CarForSalePostAddPage(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.carsRental,
              onTap: () {
                Navigator.of(context).pushRouteAndRemoveUntil(
                  const CarsOfRentalPostAddPage(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.spareParts,
              onTap: () {
                Navigator.of(context).pushRoute(
                  const SparePartsPostAddPage(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.workshops,
              onTap: () {
                Navigator.of(context).pushRoute(
                  const WorkshopPostAddPage(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.roadAssistance,
              onTap: () {
                Navigator.of(context).pushRoute(
                  const RoadAssistantPostAddPage(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class PostServiceTile extends StatelessWidget {
  const PostServiceTile({
    super.key,
    required this.labelText,
    required this.onTap,
  });

  final String labelText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(
      16,
    );
    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius,
      child: Ink(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: borderRadius,
        ),
        child: Text(
          labelText,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
      ),
    );
  }
}
