class ApiClient {
  const ApiClient._();
  static const int page = 1;
  static const int perPage = 25;

  static const String baseURL = "https://cyarty.com";

  static String getFullImageURL(String path) {
    return "$baseURL/storage/$path";
  }
}
