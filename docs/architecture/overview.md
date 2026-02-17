# Architecture Overview

## System Diagram

```
┌─────────────────────────────────────────────────┐
│                   Mobile App (Flutter)           │
│  ┌─────────┐  ┌──────────┐  ┌────────────────┐  │
│  │Onboarding│  │   Chat   │  │  Crop Profiles │  │
│  └────┬─────┘  └────┬─────┘  └───────┬────────┘  │
│       │              │                │           │
│  ┌────▼──────────────▼────────────────▼────────┐  │
│  │              Core Services                   │  │
│  │  ┌──────────┐ ┌───────────┐ ┌─────────────┐ │  │
│  │  │ AI Svc   │ │ DB Svc    │ │Connectivity │ │  │
│  │  │(HF API)  │ │(SQLite)   │ │  Service    │ │  │
│  │  └────┬─────┘ └─────┬─────┘ └──────┬──────┘ │  │
│  └───────┼──────────────┼──────────────┼────────┘  │
└──────────┼──────────────┼──────────────┼───────────┘
           │              │              │
    ┌──────▼──────┐  ┌────▼────┐   ┌─────▼─────┐
    │ Hugging Face│  │ SQLite  │   │  Network  │
    │Inference API│  │(on-device)│  │  Status   │
    └─────────────┘  └─────────┘   └───────────┘
```

## Key Data Flows

### 1. Chat Query (Online)
User input → AiService → Hugging Face API → Response → Display + Save to SQLite

### 2. Chat Query (Offline)
User input → AiService (fails) → Fallback → Offline knowledge base → Display

### 3. Onboarding
Language → Location → Crops → Experience → Save to SQLite → Navigate to Chat

## Module Responsibilities

| Module | Responsibility |
|--------|---------------|
| `features/onboarding/` | First-run user setup and profile creation |
| `features/chat/` | AI-powered Q&A interface |
| `features/crops/` | Crop profiles, calendars, pest info |
| `features/settings/` | User preferences, language, data management |
| `core/services/` | API calls, database, connectivity |
| `core/theme/` | Colors, typography, component styles |
| `core/constants/` | Strings, config values, API endpoints |
| `models/` | Data classes shared across features |
| `l10n/` | Translation files |
