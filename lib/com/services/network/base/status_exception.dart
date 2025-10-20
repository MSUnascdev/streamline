class StatusException implements Exception {
  final int statusCode;
  final String message;

  StatusException(this.statusCode, this.message);

  @override
  String toString() {
    return 'StatusException: $statusCode - $message';
  }
}