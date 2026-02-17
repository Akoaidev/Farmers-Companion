# ADR-001: Technology Stack

## Status
Accepted

## Date
2025-02-14

## Context
We need to choose a technology stack for Farmer's Companion that supports:
- Cross-platform mobile (Android + iOS) from a single codebase
- Offline-first architecture for low-connectivity environments
- Low resource footprint (2GB RAM devices, Android 8+)
- Free or minimal-cost AI integration
- Easy onboarding for open-source contributors

## Decision

| Layer | Choice | Rationale |
|-------|--------|-----------|
| Frontend | Flutter | Best offline support, smallest bundle, fast on low-end devices |
| AI/LLM | Hugging Face Inference API (Mistral 7B) | Free tier, no token billing, open-source models |
| Local DB | SQLite (sqflite) | Mature, zero-config, excellent Flutter support |
| Backend | Supabase (free tier) | Open-source, PostgreSQL, auth, future cloud sync |
| State Mgmt | Provider | Simple, official Flutter recommendation, low learning curve |
| CI/CD | GitHub Actions | Free for public repos, good Flutter support |

## Alternatives Considered

### Frontend
- **React Native**: Larger bundle, bridge overhead on low-end devices, weaker offline story
- **PWA**: No app store presence, limited device API access, poor offline on older Android

### AI
- **OpenAI API**: Costs ~$0.002/query, unsustainable at scale without funding
- **On-device LLM (TinyLlama)**: Future Phase 3 goal, but too heavy for MVP on 2GB devices

### Backend
- **Firebase**: Vendor lock-in, less open-source friendly
- **Custom Node.js**: Unnecessary complexity for MVP

## Consequences
- Team must learn Dart (mitigated: similar to Java/JS, good docs)
- HF free tier has cold starts (~20s first query) — mitigated by loading indicator
- SQLite schema changes need migration strategy as app evolves
