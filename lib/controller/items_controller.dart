import "package:cyarty/model/response/item.dart";
import "package:cyarty/repository/items_repository.dart";
import "package:get/get.dart";

class ItemsController extends GetxController {
  final int id;
  RxBool isLoading = true.obs;
  Rx<ItemModel> itemModel = ItemModel().obs;

  ItemsController(this.id);

  @override
  void onInit() {
    getItems();
    super.onInit();
  }

  Future<void> getItems() async {
    final results = await itemsRepository.fetchItems(id);

    results.fold((l) {
      isLoading.value = false;
    }, (r) {
      print(r.data);
      itemModel.value = ItemModel.fromJson(r.data);
      isLoading.value = false;
    });
  }
}
