# Changelog

All notable changes to the project `JsonDart` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased

- Fixed `sjsonWithoutWrappers` for edge-whitespace-padded input and made malformed/unclosed wrappers throw `FormatException` instead of returning truncated text or incidental range errors.
- Made `sJsonWithSignificantFields` return parseable JSON instead of Dart `Map.toString()` text.
- Masked newline characters in secret values processed by `blured`.
- Added regression coverage for typed decoding, wrapper edges and malformed input, parseable significant-field JSON, and newline masking; corrected example comments.

## 0.1.5
- Deleted the vacuous `json_string_test` placeholder; the real coverage lives in `object_test` and `json_map_test`.

- Provided a link to [webduet.de](https://webduet.de "The Modern Planet-Scale Site for Your Ambitions") into `README`.
- Enhanced [Fresher's badge](https://github.com/signmotion/fresher).
- Upgraded dependencies.

## 0.1.4

- Changed the style for shields in `README`.
- Added a link to [Awesome Flutter](https://github.com/Solido/awesome-flutter) in `example/README`.
- Stabilized CI for tests.
- Excluded some folders from the analysis.
- Updated cover.

## 0.1.3

- Enhanced `README`: added an opening speech in Welcome section, What's New section, shorted sentences, added a link to [CodeTriangle](https://codetriage.com), replaced badges with supported platforms to <https://badgen.net/pub>, etc.
- Upgraded dependencies.

## 0.1.2

- Added a help for first-time contributor in `README`.
- Provided supported platforms.
- Included a link to tests and more badges from `README`.
- Updated description.

## 0.1.1

- Added CI.
- Provided badges to `README`.

## 0.1.0

- Initial release.
