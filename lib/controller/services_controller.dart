import 'package:cyarty/model/response/services.dart';
import 'package:cyarty/repository/services_repository.dart';
import 'package:get/get.dart';

class ServicesController extends GetxController {
  RxList<Services> services = <Services>[].obs;

  RxList<String> categories = ['All'].obs;
  @override
  void onInit() {
    fetchServices();
    super.onInit();
  }

  fetchServices() async {
    final results = await servicesRepository.fetchServices();

    results.fold((l) {}, (r) {
      print(r.data);

      final results = r.data['data'];

      if ((results as List).isNotEmpty) {
        for (var element in results) {
          services.add(Services.fromMap(element));
          if (!categories
              .contains(Services.fromMap(element).service_type.name)) {
            categories.add(Services.fromMap(element).service_type.name);
          }
        }
        services.value = services.toSet().toList();
      }
    });
  }
}
