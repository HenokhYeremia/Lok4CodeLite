class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => message;

  factory AppException.network(String message) =>
      AppException(message, code: 'NETWORK_ERROR');

  factory AppException.server(String message) =>
      AppException(message, code: 'SERVER_ERROR');

  factory AppException.cache(String message) =>
      AppException(message, code: 'CACHE_ERROR');

  factory AppException.unknown([String? message]) =>
      AppException(message ?? 'Terjadi kesalahan yang tidak diketahui');
}
