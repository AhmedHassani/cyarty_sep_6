import 'package:cyarty/model/response/services.dart';
import 'package:cyarty/repository/services_repository.dart';
import 'package:get/get.dart';

class ServicesController extends GetxController {
  RxList<Services> services = <Services>[].obs;
  RxList<Services> filteredservices = <Services>[].obs;

  RxList<String> categories = ['All'].obs;

  RxString filter = 'All'.obs;
  @override
  void onInit() {
    fetchServices();
    ever(filter, filterServices);
    super.onInit();
  }

  filterServices(String m) {
    switch (m) {
      case "All":
        services.value = filteredservices;
        break;
      default:
        services.value = filteredservices;
        services.value =
            services.where((p0) => p0.service_type.name == m).toList();
    }
  }

  fetchServices() async {
    final results = await servicesRepository.fetchServices();
    filteredservices.clear();
    services.clear();

    results.fold((l) {}, (r) {
      print(r.data);

      final results = r.data['data'];

      if ((results as List).isNotEmpty) {
        for (var element in results) {
          services.add(Services.fromMap(element));
          filteredservices.add(Services.fromMap(element));
          if (!categories
              .contains(Services.fromMap(element).service_type.name)) {
            categories.add(Services.fromMap(element).service_type.name);
          }
        }
        services.value = services.toSet().toList();
      }
    });
  }

  setFilter(String category) {
    filter.value = category;
  }
}
