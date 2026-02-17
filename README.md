# 🌱 Farmer's Companion

**AI-powered farming guidance that works anywhere — even offline.**

Farmer's Companion helps smallholder farmers make better decisions about crop selection, planting, pest management, and harvesting through accessible, context-aware AI guidance.

## Why?

800 million+ smallholder farmers grow 80% of the world's food but often lack access to timely agricultural advice. Farmer's Companion puts expert guidance in every farmer's pocket — no expensive data plan required.

## Features

- **AI Chat** — Ask farming questions in plain language, powered by open-source AI models
- **Offline Knowledge Base** — Essential crop guides available without internet
- **Crop Profiles** — Planting calendars, water needs, pest solutions for common crops
- **Multilingual** — Available in English, French, Spanish, Swahili, Hausa, and more
- **Accessible** — Designed for low-end devices, large touch targets, high contrast

## Quick Start

```bash
# Prerequisites: Flutter SDK, Android Studio
git clone https://github.com/Akoaidev/Farmers-Companion.git
cd Farmers-Companion/mobile
cp ../.env.example ../.env  # Add your HuggingFace token
flutter pub get
flutter run
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Mobile | Flutter |
| AI | Hugging Face (Mistral 7B) |
| Local DB | SQLite |
| Backend | Supabase (planned) |
| CI/CD | GitHub Actions |

## Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

Priority areas: translations, crop data for your region, accessibility improvements, and bug fixes.

## License

MIT — see [LICENSE](LICENSE)

## Contact

Built with care for farmers worldwide. Questions? Open a [Discussion](https://github.com/Akoaidev/Farmers-Companion/discussions).
