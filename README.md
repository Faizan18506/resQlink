# ResQLink · Flutter

An emergency response prototype that brings location, an SOS screen and request history into one mobile app. The codebase separates shared utilities from feature screens and includes a [detailed implementation guide](IMPLEMENTATION_GUIDE.md).

**Demo scope** — Use simulated locations and test accounts. Do not rely on this prototype to contact emergency services.

## Code walkthrough

| Question | Start here |
| --- | --- |
| How does the app start? | [Flutter entry point](lib/main.dart) and [app setup](lib/app) |
| Where does a request begin? | [Home](lib/features/home/presentation) and [SOS screen](lib/features/sos_functioanlity/sos_screen.dart) |
| What can someone review afterwards? | [Request history](lib/features/history/presentation) and [notifications](lib/features/notification) |
| Which libraries support the flow? | [Dependencies](pubspec.yaml) include Google Maps, Geolocator, geocoding, flutter_bloc and Dio. |

## Local setup

Use a Flutter SDK with Dart compatible with `^3.7.0`. Set up Android Studio or Xcode for the target device. For map and network features, use your own development configuration and a test backend. Do not commit credentials.

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

## Suggested walkthrough

Start with location access denied, then enable it with a mock location and compare the map state. Review the SOS screen without submitting a live request. Use test records to check the empty and populated history views. For implementation details, follow the [project guide](IMPLEMENTATION_GUIDE.md).
