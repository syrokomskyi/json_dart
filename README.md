[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/json_dart/master/images/warpgogol-mark.png) open engineering

Extension methods for handling JSON in Dart: pretty-print objects, decode strings into typed maps and lists, blur secret fields, and drop insignificant fields.


API fingerprint:

```dart
final json = {'answer': 42}.sjson;
final map = '{"answer": 42}'.jsonMap;
final safe = {'api_key': 'secret'}.blured();
```

[![Pub version](https://img.shields.io/pub/v/json_dart.svg)](https://pub.dev/packages/json_dart)
[![CI](https://github.com/syrokomskyi/json_dart/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/json_dart/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/json_dart)](https://pub.dev/packages/json_dart/score)

[pub.dev](https://pub.dev/packages/json_dart) | [API reference](https://pub.dev/documentation/json_dart/latest/) | [Repository](https://github.com/syrokomskyi/json_dart) | [License](https://github.com/syrokomskyi/json_dart/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `json_dart` to this project.

Inspect the installed package version and public API. Use `package:json_dart/json_dart.dart` and the package's extension methods instead of handwritten JSON encoding and decoding glue while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Sanitize a configuration map before logging it:**

```text
Sanitize a configuration JSON map with `json_dart` before logging it in a Dart command-line application.

Blur the values of fields whose keys contain secret-like fragments with `blured`, drop insignificant fields with `jsonWithSignificantFields`, and print the result through `sjsonInLine`.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add json_dart
```

Import it:

```dart
import 'package:json_dart/json_dart.dart';
```

Blur secret-like fields in a map and print the result:

```dart
final sanitized = {'api_key': '12345-my-key-value', 'ok': true}.blured();
print(sanitized);
```

```text
{api_key: ******************, ok: true}
```

## Capability map

The package extends `Object`, `String`, `Vector2`, and the JSON typedefs `JsonMap` (`Map<String, dynamic>`) and `JsonList` (`List<dynamic>`). It also exposes the top-level functions `jsonEncoder` and `jsonDecoder`.

| Receiver | Member | Kind | Description |
| --- | --- | --- | --- |
| `Object` | `sjson` | getter | Formatted JSON string with a two-space indent. |
| `Object` | `sjsonInLine` | getter | Single-line JSON string. |
| `Object` | `sjsonInLineWithoutWrappers` | getter | Single-line JSON without the outermost wrapper. |
| `String` | `jsonMap` | getter | Decodes the string into a `JsonMap`. |
| `String` | `jsonList` | getter | Decodes the string into a `JsonList`. |
| `String` | `sjsonWithoutWrappers` | getter | Strips the outermost wrapper and the common indentation of a JSON string. |
| `JsonMap` | `blured()` | method | Returns a copy with string values masked when the key contains a secret-like fragment. |
| `JsonMap` | `jsonWithSignificantFields` | getter | Returns a copy without proto3-style default values; recurses into nested maps. |
| `JsonMap` | `sJsonWithSignificantFields` | getter | JSON-encoded string form of `jsonWithSignificantFields`. |
| `JsonMap` | `sjsonWithoutWrappers` | getter | Convenience shortcut through the string form. |
| `JsonList` | `sjsonWithoutWrappers` | getter | Convenience shortcut through the string form. |
| `Vector2` | `json` | getter | Encodes the vector as a `[x, y]` list. |
| library | `jsonEncoder` | function | Encodes a value with configurable indent and `toEncodable`. |
| library | `jsonDecoder` | function | Decodes a JSON string through `dart:convert`. |

## Usage

The examples assume the import:

```dart
import 'package:json_dart/json_dart.dart';
```

### Pretty-print an object as JSON

```dart
print({'answer': 42, 'ok': true}.sjson);
```

```json
{
  "answer": 42,
  "ok": true
}
```

Use `sjsonInLine` for a single-line form. Objects without a JSON representation fall back to their `toString()`; `Vector2` from `vector_math` encodes as a `[x, y]` list.

### Decode a JSON string

```dart
final map = '{"answer": 42}'.jsonMap;
final list = '[1, 2, 3]'.jsonList;
```

### Blur secret-like fields

```dart
final sanitized = {'api_key': '12345-my-key-value', 'user': 'ada'}.blured();
print(sanitized);
```

```text
{api_key: ******************, user: ada}
```

A field is masked when its key contains one of the fragments `key`, `passw`, `psw`, or `secret`; pass `nameContains` to `blured` to use your own fragments. Masking replaces every character of a string value with the replacer, so the length of the original value remains visible.

### Keep significant fields only

```dart
const json = <String, dynamic>{
  'null': null,
  'false_bool': false,
  'ok': true,
  'zero_int': 0,
  'empty_string': '',
  'empty_list': <int>[],
  'empty_map': <String, dynamic>{},
};
print(json.jsonWithSignificantFields);
```

```text
{ok: true}
```

The removal follows the proto3 default-value rules and recurses into nested maps. Use `sJsonWithSignificantFields` for the JSON-encoded string form.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

The package is pure Dart and runs wherever the Dart SDK runs.

`blured` matches keys by substring, so a key like `monkey` matches the fragment `key`; pass explicit `nameContains` fragments when your schema needs narrower matching. Masking applies to string values at the top level of the map — nested maps are not recursed.

Encoding of types without a JSON representation falls back to `toString()`. Pass a custom `toEncodable` to `jsonEncoder` when your model types need their own encoding.

`sjsonWithoutWrappers` expects a matching outer object, array, or string wrapper after edge whitespace is trimmed; malformed or unclosed wrappers throw `FormatException`.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/json_dart/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/json_dart/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/json_dart/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/json_dart/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/json_dart/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/json_dart/master/images/warpgogol-mark.png) open engineering
