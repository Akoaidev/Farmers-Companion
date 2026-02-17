# Contributing to Farmer's Companion

Thank you for helping farmers worldwide! Here's how to contribute.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/YOUR_USERNAME/Farmers-Companion.git`
3. Install Flutter: https://docs.flutter.dev/get-started/install
4. Run `cd mobile && flutter pub get`
5. Run `flutter run` to verify setup

## Development Workflow

1. Create a branch from `develop`: `git checkout -b feat/your-feature`
2. Make your changes
3. Run `flutter analyze` — fix all issues
4. Run `flutter test` — all tests must pass
5. Commit using conventional commits: `feat:`, `fix:`, `docs:`, `refactor:`
6. Push and open a PR against `develop`

## Code Guidelines

- No hardcoded strings — use `core/constants/app_strings.dart`
- No hardcoded API keys — use environment variables
- Minimum touch target: 48x48dp
- Test on low-end device emulator before submitting

## Adding Translations

1. Add your language file in `lib/l10n/`
2. Add the language option in `onboarding_screen.dart`
3. Test the full onboarding flow in your language

## Questions?

Open a GitHub Discussion or reach out to the maintainers.
