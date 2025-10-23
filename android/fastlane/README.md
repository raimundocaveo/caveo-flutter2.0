fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

## Android

### android test

```sh
[bundle exec] fastlane android test
```

Runs all the tests

### android get_next_version_code

```sh
[bundle exec] fastlane android get_next_version_code
```

Get next version code from Play Store

### android build_flutter

```sh
[bundle exec] fastlane android build_flutter
```

Build Flutter app with auto-incremented version

### android beta

```sh
[bundle exec] fastlane android beta
```

Submit a new Beta Build to Crashlytics Beta

### android build_only

```sh
[bundle exec] fastlane android build_only
```

Build only (without upload) for parallel builds

### android upload_only

```sh
[bundle exec] fastlane android upload_only
```

Upload only (assumes build is already done)

### android deploy

```sh
[bundle exec] fastlane android deploy
```

Build and Deploy to Play Store with auto version

### android deploy_legacy

```sh
[bundle exec] fastlane android deploy_legacy
```

Deploy a new version to Google Play (legacy)

----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).
