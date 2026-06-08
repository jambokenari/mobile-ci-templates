# mobile-ci-templates

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Production-ready CI/CD templates for React Native & Flutter mobile apps. GitHub Actions workflows + Fastlane configs for iOS and Android.

## What's Included

- 🍎 **iOS Build Workflow** — build, test, and deploy to TestFlight
- 🤖 **Android Build Workflow** — build, test, and deploy to Play Store
- 🚀 **Fastlane Config** — beta and release lanes for both platforms
- 📜 **Utility Scripts** — version bumping, APK signing

## Quick Start

1. Copy `.github/workflows/` to your repo
2. Copy `fastlane/` to your repo
3. Set up GitHub Secrets:

| Secret | Description |
|--------|-------------|
| `IOS_P12` | iOS signing certificate (base64) |
| `IOS_P12_PASSWORD` | Certificate password |
| `ASC_API_KEY` | App Store Connect API key |
| `ANDROID_KEYSTORE` | Android keystore (base64) |
| `PLAY_STORE_JSON` | Play Store service account JSON |

## Usage

```bash
# Bump version
./scripts/bump-version.sh patch

# Sign Android APK
./scripts/sign-android.sh app-unsigned.apk
```

## Customization

Edit the workflow files to match your:
- Xcode version and scheme names
- Android build variants
- Fastlane lane names
- Slack notification channels

## License

[MIT](LICENSE)
