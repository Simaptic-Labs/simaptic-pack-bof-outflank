# Changelog

All notable changes to `simaptic-pack-bof-outflank` are documented here, in the
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format. Versions follow
[semver](https://semver.org): patch for a module fix, minor for a new module or
option, major for a removed or renamed module or a removed option.

## [1.0.3] - 2026-12-23

### Fixed

- Rename `agent_language` keyword argument to `beacon_language` in `format_bof_output()` calls to match Simaptic CE's renamed parameter

## [1.0.2]

### Fixed

- Rename `empire.server` imports to `simaptic.server` and fix `context.agent_language` → `context.beacon_language` in all 7 custom-generate modules.
- Pin CI to `simaptic-pack-ci` and rename workflow inputs.

## [1.0.1]

### Changed

- Depends on the `csharp-core` pack (`>=1.1.0`), which ships the RunCOFF loader the .NET agent runs BOF tasks through.

## [1.0.0]

### Added

- Initial release: the `bof-outflank` modules, split from Empire core.
