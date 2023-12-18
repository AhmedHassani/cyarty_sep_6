import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/edit_profile_controller.dart";
import "package:cyarty/views/posts/cars_for_rental_post_add_page.dart";
import "package:cyarty/views/posts/cars_for_sale_post_add_page.dart";
import "package:cyarty/views/posts/road_assistant_post.dart";
import "package:cyarty/views/posts/spare_parts_post_add_page.dart";
import "package:cyarty/views/posts/workshop_post_add_page.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

class PostAddPage extends StatefulWidget {
  const PostAddPage({super.key});

  @override
  State<PostAddPage> createState() => _PostAddPageState();
}

class _PostAddPageState extends State<PostAddPage> {
  Box users = Get.find<Box>(tag: userTag);

  @override
  Widget build(BuildContext context) {
    final c = Get.put(EditProfileController());

    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final serviceTypeId = c.profile.value.service?.serviceTypeId;

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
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
            if (serviceTypeId == null || serviceTypeId == 1)
              PostServiceTile(
                labelText: l10n.carsForSale,
                onTap: () {
                  Get.to(CarForSalePostAddPage.new);
                },
              ),
            if (serviceTypeId == null || serviceTypeId == 4)
              PostServiceTile(
                labelText: l10n.spareParts,
                onTap: () {
                  Get.to(SparePartsPostAddPage.new);
                },
              ),
            if (serviceTypeId == null || serviceTypeId == 5)
              PostServiceTile(
                labelText: l10n.workshops,
                onTap: () {
                  Get.to(WorkshopPostAddPage.new);
                },
              ),
            if (serviceTypeId == null || serviceTypeId == 3)
              PostServiceTile(
                labelText: l10n.roadAssistance,
                onTap: () {
                  Get.to(RoadAssistant.new);
                },
              ),
            if (serviceTypeId == null || serviceTypeId == 2)
              PostServiceTile(
                labelText: l10n.carsRental,
                onTap: () {
                  Get.offAll(CarsOfRentalPostAddPage.new);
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
    final borderRadius = BorderRadius.circular(16);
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
