import "package:cyarty/common_lib.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:gap/gap.dart";

@RoutePage()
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
        child: ColumnSeparated(
          separatorBuilder: (_) => const Gap(16),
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
                context.router.push(
                  const CarForSalePostAddRoute(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.carsRental,
              onTap: () {
                context.router.push(
                  const CarsOfRentalPostAddRoute(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.spareParts,
              onTap: () {
                context.router.push(
                  const SparePartsPostAddRoute(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.workshops,
              onTap: () {
                context.router.push(
                  const WorkshopPostAddRoute(),
                );
              },
            ),
            PostServiceTile(
              labelText: l10n.roadAssistance,
              onTap: () {
                context.router.push(
                  const RoadAssistantPostAddRoute(),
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
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
