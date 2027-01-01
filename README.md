# 쿵로그 Front-End

## 개발 환경

- Flutter 3.50.4 Stable, Dart 3.14.4
- Android SDK 36, 최소 API 24, JDK 21, Gradle Wrapper 9.5.0
- iOS 15 이상, Mac과 Xcode 26

개발용 앱 식별자는 Android와 iOS 모두 `com.kunglog.app`이다. 팀 공통 규칙은 [컨벤션 v1.9](https://github.com/KungLog/Convention)에서 확인한다.

## 실행과 검증

```sh
flutter --version
flutter doctor -v
flutter pub get --enforce-lockfile
flutter run
```

초기 화면은 API 주소 없이 실행된다. 추후 API 연결 설정은 `.env.example`을 복사한 `.env`에 작성하고 `flutter run --dart-define-from-file=.env`로 전달한다. `APP_ENV`는 `local`, `mock`, `development`, `demo`, `production` 중 하나다. `API_BASE_URL`은 서버 주소이며 앱 설정에 비밀값을 넣지 않는다.

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-pub
flutter test --no-pub
flutter build apk --debug --no-pub
```

Mac에서는 `flutter build ios --no-codesign --no-pub`로 빌드한다. GitHub Actions에서 Android 빌드와 iOS 무서명 빌드를 확인한다.
