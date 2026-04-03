class BackendException implements Exception {
  const BackendException(this.message);
  final String message;

  @override
  String toString() => message;
}

class BackendUnauthorizedException extends BackendException {
  const BackendUnauthorizedException([super.message = 'غير مصرح بتنفيذ العملية']);
}
