#!/bin/bash
# Setup script for Farmer's Companion development environment
set -e

echo "🌱 Setting up Farmer's Companion..."

# Create directories that need .gitkeep (Git doesn't track empty folders)
dirs=(
  "docs/design"
  "docs/api"
  "mobile/assets/images"
  "mobile/assets/data"
  "mobile/assets/l10n"
  "mobile/lib/models"
  "mobile/lib/l10n"
  "mobile/lib/shared/widgets"
  "mobile/lib/features/crops/screens"
  "mobile/lib/features/crops/widgets"
  "mobile/lib/features/crops/providers"
  "mobile/lib/features/settings/screens"
  "mobile/lib/features/settings/widgets"
  "mobile/lib/features/settings/providers"
  "mobile/lib/features/onboarding/widgets"
  "mobile/lib/features/onboarding/providers"
  "mobile/lib/features/chat/widgets"
  "mobile/lib/features/chat/providers"
  "mobile/test/unit"
  "mobile/test/widget"
  "mobile/test/integration"
  "backend/src"
  "backend/tests"
  "backend/database"
  "shared"
)

for dir in "${dirs[@]}"; do
  mkdir -p "$dir"
  if [ -z "$(ls -A "$dir" 2>/dev/null)" ]; then
    touch "$dir/.gitkeep"
  fi
done

echo "📦 Installing Flutter dependencies..."
cd mobile
flutter pub get
echo ""
echo "✅ Setup complete! Run 'cd mobile && flutter run' to start."
