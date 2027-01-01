import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppEnvironment { local, mock, development, demo, production }

Uri parseApiBaseUrl(String environment, String value) {
  final env = AppEnvironment.values.byName(environment);
  final uri = Uri.parse(value);
  final local = env == AppEnvironment.local || env == AppEnvironment.mock;
  if (uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment ||
      !(uri.scheme == 'https' || (local && uri.scheme == 'http'))) {
    throw const FormatException('API_BASE_URL 설정을 확인하세요.');
  }
  return uri;
}

// API가 필요할 때만 설정을 읽는다. 주소가 없을 때 운영 서버로 연결하지 않는다.
final apiClientProvider = Provider<Dio>((ref) {
  final uri = parseApiBaseUrl(
    const String.fromEnvironment('APP_ENV', defaultValue: 'local'),
    const String.fromEnvironment('API_BASE_URL'),
  );
  final client = Dio(BaseOptions(baseUrl: uri.toString()));
  ref.onDispose(() => client.close(force: true));
  return client;
});
