import "dart:io";

class ProfileRequest {
  final String name;
  final String serviceName;
  final String serviceGovernorateID;
  final String serviceCityID;
  final String serviceAddress;
  final String serviceDescription;
  final String serviceTypeID;
  final String servicePhone;
  final List<File> serviceImages;
  ProfileRequest({
    required this.name,
    required this.serviceName,
    required this.serviceGovernorateID,
    required this.serviceCityID,
    required this.serviceAddress,
    required this.serviceDescription,
    required this.serviceTypeID,
    required this.servicePhone,
    required this.serviceImages,
  });
}
