import "package:cyarty/model/response/services.dart";
import "package:cyarty/repository/services_repository.dart";
import "package:get/get.dart";

class ServicesController extends GetxController {
  RxList<Services> services = <Services>[].obs;
  RxList<Services> filteredServices = <Services>[].obs;

  RxList<String> categories = [
    "All",
    "Cars For Sale",
    "Cars Rental",
    "Road Assistance",
    "Spare parts",
    "Workshops",
  ].obs;

  RxString filter = "All".obs;
  @override
  void onInit() {
    fetchServices();
    ever(filter, filterServices);
    super.onInit();
  }

  void filterServices(String m) {
    switch (m) {
      case "All":
        services.value = filteredServices;
        break;
      default:
        services.value = filteredServices;
        services.value =
            services.where((p0) => p0.serviceType.name == m).toList();
    }
  }

  void fetchServices() async {
    final results = await servicesRepository.fetchServices();
    filteredServices.clear();
    services.clear();

    results.fold((l) {}, (r) {
      print(r.data);

      final results = r.data["data"];

      if ((results as List).isNotEmpty) {
        for (var element in results) {
          services.add(Services.fromMap(element));
          filteredServices.add(Services.fromMap(element));
        }
        services.value = services.toSet().toList();
      }
    });
  }

  void setFilter(String category) {
    filter.value = category;
  }
}
