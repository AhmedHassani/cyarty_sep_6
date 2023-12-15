class Failure {
  String message;
  Map<String, dynamic> errors;
  String statusCode;

  Failure({
    required this.message,
    required this.errors,
    required this.statusCode,
  });
}
