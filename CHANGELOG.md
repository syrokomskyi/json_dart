# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.10.0 <4.0.0` for the current runtime dependency line.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.

### Security

- Newline characters in secret values processed by `blured` are now masked.

### Fixed

- `sjsonWithoutWrappers` now handles edge-whitespace-padded input correctly.
- Malformed or unclosed wrappers now throw `FormatException` instead of returning truncated text or incidental range errors.
- `sJsonWithSignificantFields` now returns parseable JSON instead of Dart `Map.toString()` text.
- Added regression coverage for typed decoding, wrapper edges, malformed input, parseable significant-field JSON, and newline masking.
- Corrected example comments.

## 0.1.5

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Deleted the vacuous placeholder test and upgraded dependencies.

## 0.1.4

### Docs

- Updated shields, cover art, and the example README.

### CI/Infra

- Stabilized CI test execution and narrowed analysis exclusions.

## 0.1.3

### Docs

- Iterated on README presentation and platform metadata.

### CI/Infra

- Upgraded dependencies.

## 0.1.2

### Docs

- Added first-time-contributor guidance, supported platforms, test links, badges, and an updated description.

## 0.1.1

### CI/Infra

- Added CI and README badges.

## 0.1.0

### Added

- Initial release.
