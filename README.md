# DOPE of Record

An Android-first shooting app — DOPE (*Data On Previous Engagement*) journal and
basic ballistic calculator. Track guns, scopes, loads, loadouts, and range
sessions; record holds at distance; compute drop/windage from BC + MV +
atmospherics.

By [clipclapclop.com](https://clipclapclop.com).

## Development

```sh
flutter pub get
dart run build_runner build
flutter run -d <android-device>
```

Run tests:

```sh
flutter test
```
