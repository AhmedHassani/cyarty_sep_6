import 'dart:io';

class ProfileRequest {
  final String name;
  final String service_name;
  final String service_governorate_id;
  final String service_city_id;
  final String service_address;
  final String service_description;
  final String service_type_id;
  final String service_phone;
  final List<File> service_images;
  ProfileRequest({
    required this.name,
    required this.service_name,
    required this.service_governorate_id,
    required this.service_city_id,
    required this.service_address,
    required this.service_description,
    required this.service_type_id,
    required this.service_phone,
    required this.service_images,
  });
}
