# Example

This example demonstrates `json_dart` in a single-file Dart program: a configuration-like map is sanitized with `blured` and reduced to its significant fields with `jsonWithSignificantFields`.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
