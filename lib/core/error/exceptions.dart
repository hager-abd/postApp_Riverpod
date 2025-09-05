class ServerException implements Exception {
  final int statusCode;
  ServerException(this.statusCode);
}
class CacheException implements Exception {}
class NetworkException implements Exception {}