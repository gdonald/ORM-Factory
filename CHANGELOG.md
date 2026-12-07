# Changelog

All notable changes to `ORM::Factory` are documented here.

## 0.9.2 - 2026-12-07

### Changed

- Inferring a factory's class name camelizes through `Text::Inflector`, which
  is now a dependency. An acronym registered with
  `Text::Inflector.inflections: { .acronym('API') }` keeps its case, so
  `'api-key'` infers `APIKey`.

## 0.9.1 - 2026-07-11

### Fixed

- Silence `ORM::ActiveRecord` SQL logging in each `behave` worker through a `.behave` config file, so SQL log lines no longer corrupt a worker's JSON event stream in CI.

## 0.9.0 - 2026-06-24

### Added

- Bare-name DSL (`ORM::Factory::DSL`), an opt-in module that defines factories without the leading-dot method-call syntax. Plain Raku exported subs over a dynamic builder, re-exporting the build and query helpers so it is self-contained.
- Migration support for setting up and tearing down database schema in specs.
- Configuration and linting.
- Build and save options.
- Callbacks.
- Variants.
- Associations.
- Factory inheritance.
- Build strategies.
- `factory` binary.

### Changed

- Use `ORM::ActiveRecord` enums.
- Updated to match the latest `behave --parallel`.
- Shorter factory definition syntax.

### Fixed

- Doc warnings.
- CI truncation between specs.
- `.throw` handling.
