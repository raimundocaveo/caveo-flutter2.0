fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

## iOS

### ios build_appstore_ipa

```sh
[bundle exec] fastlane ios build_appstore_ipa
```



### ios fetch_certificates

```sh
[bundle exec] fastlane ios fetch_certificates
```

Fetch the Development, AdHoc and Distribution Certificates

### ios create_profiles

```sh
[bundle exec] fastlane ios create_profiles
```

Register devices, create certificates and provisioning profiles

### ios update_profiles

```sh
[bundle exec] fastlane ios update_profiles
```

Update profiles for newly added devices

### ios generate_icon

```sh
[bundle exec] fastlane ios generate_icon
```

Generate all necessary icons and put on assets

### ios create_itunes_app

```sh
[bundle exec] fastlane ios create_itunes_app
```

Create app in iTunes Connect and developer portal

### ios deploy_testflight

```sh
[bundle exec] fastlane ios deploy_testflight
```

Deploy a version on TestFlight

### ios upload_symbols

```sh
[bundle exec] fastlane ios upload_symbols
```



### ios install

```sh
[bundle exec] fastlane ios install
```

Install all project dependencies (cocoapods)

### ios test

```sh
[bundle exec] fastlane ios test
```

Run all unit Tests, check coverage threshold and generates a html convarege report

----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).
