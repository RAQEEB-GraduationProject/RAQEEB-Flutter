class ApiConfig {
  /// The RAQEEB backend (same server as Swagger: https://raqeeb.tryasp.net/swagger).
  static const baseUrl = 'https://raqeeb.tryasp.net';

  /// The free server may be asleep: the first request can take several seconds.
  static const timeout = Duration(seconds: 20);
}
