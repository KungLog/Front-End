import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kunglog/app/app.dart';
import 'package:kunglog/core/network/api_client.dart';

void main() {
  testWidgets('API 주소 없이도 앱이 시작된다', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: KungLogApp()));
    await tester.pumpAndSettle();
    expect(find.text('쿵로그'), findsOneWidget);
  });

  test('로컬과 모의 환경만 HTTP를 허용한다', () {
    const url = 'http://127.0.0.1:4010';
    for (final env in ['local', 'mock']) {
      expect(parseApiBaseUrl(env, url).port, 4010);
    }
    for (final env in ['development', 'demo', 'production']) {
      expect(() => parseApiBaseUrl(env, url), throwsFormatException);
      expect(parseApiBaseUrl(env, 'https://example.org').scheme, 'https');
    }
  });

  test('빈 주소와 알 수 없는 환경에 기본 서버를 할당하지 않는다', () {
    expect(() => parseApiBaseUrl('local', ''), throwsFormatException);
    expect(
      () => parseApiBaseUrl('unknown', 'https://example.org'),
      throwsArgumentError,
    );
  });
}
