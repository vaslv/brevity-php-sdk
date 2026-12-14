# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Changes up to and including 1.3.1 are in the git history and release tags.

## [2.0.0] - 2026-12-14

### Added

- Guzzle 8 support (`^8.6.4`); network failures that Guzzle 8 reports as
  PSR-18 `NetworkExceptionInterface` (e.g. a read timeout before headers) are
  retried like connection failures.

### Removed

- **Breaking:** support for PHP below 8.2 and for Guzzle 6. The package now
  requires PHP `^8.2` and `guzzlehttp/guzzle` `^7.17.4 || ^8.6.4` — the first
  releases without known security advisories (including CVE-2026-69246).
  Composer 2.9+ refuses to install versions with known advisories by default,
  so the older floors could no longer be installed or tested. Applications on
  older PHP or Guzzle stay on 1.3.x.
- The Laravel bridge is tested on Laravel 11–13 only (was 5.8+).

[2.0.0]: https://github.com/vaslv/brevity-php-sdk/compare/1.3.1...2.0.0
