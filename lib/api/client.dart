class ApiClient {
  const ApiClient._();
  static const int offset = 0;
  static const int limit = 25;

  static const String baseURL = "https://cyarty.com";

  static String getFullImageURL(String path) {
    return "$baseURL/storage/$path";
  }
}
