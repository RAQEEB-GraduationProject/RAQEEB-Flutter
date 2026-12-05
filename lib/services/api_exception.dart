/// Error returned by the RAQEEB backend (or a network problem).
///
/// Every backend error has the shape:
/// `{ "success": false, "message": "...", "errorCode": "...", "errors": [ { "field": "...", "message": "..." } ] }`
class ApiException implements Exception {
  /// HTTP status (0 = no response: no internet / timeout).
  final int statusCode;

  /// Backend error code, e.g. `PATIENT_NOT_FOUND`, `INVALID_CHECKIN_ANSWERS`.
  final String? errorCode;

  /// Text to show to the user (already written by the backend).
  final String message;

  /// Field errors, e.g. `{ field: "symptoms[0].answers[1].value", message: "..." }`.
  final List<ApiFieldError> errors;

  const ApiException({
    required this.statusCode,
    required this.message,
    this.errorCode,
    this.errors = const [],
  });

  bool get isNetworkError => statusCode == 0;

  @override
  String toString() => 'ApiException($statusCode, $errorCode): $message';
}

class ApiFieldError {
  final String field;
  final String message;

  const ApiFieldError(this.field, this.message);
}

/// 401: the token expired (after 7 days) or the account was deactivated.
/// The session is already cleared when this is thrown → send the user to the Login screen.
class UnauthorizedException extends ApiException {
  const UnauthorizedException()
      : super(statusCode: 401, message: 'Your session has ended. Please log in again.');
}
