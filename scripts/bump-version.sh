#!/usr/bin/env bash
set -euo pipefail

# Bump version across iOS and Android projects
# Usage: ./bump-version.sh <major|minor|patch>

BUMP_TYPE="${1:-patch}"
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# Read current version from package.json
CURRENT=$(node -p "require('$PROJECT_ROOT/package.json').version")
IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT"

case "$BUMP_TYPE" in
  major) MAJOR=$((MAJOR + 1)); MINOR=0; PATCH=0 ;;
  minor) MINOR=$((MINOR + 1)); PATCH=0 ;;
  patch) PATCH=$((PATCH + 1)) ;;
  *) echo "Invalid bump type: $BUMP_TYPE"; exit 1 ;;
esac

NEW_VERSION="$MAJOR.$MINOR.$PATCH"
echo "Bumping $CURRENT → $NEW_VERSION"

# Update package.json
sed -i "s/\"version\": \"$CURRENT\"/\"version\": \"$NEW_VERSION\"/" "$PROJECT_ROOT/package.json"

# Update iOS
if [ -f "$PROJECT_ROOT/ios/App.xcodeproj/project.pbxproj" ]; then
  agvtool new-marketing-version "$NEW_VERSION"
fi

# Update Android
if [ -f "$PROJECT_ROOT/android/app/build.gradle" ]; then
  sed -i "s/versionName \".*\"/versionName \"$NEW_VERSION\"/" "$PROJECT_ROOT/android/app/build.gradle"
  # Increment version code
  CURRENT_CODE=$(grep 'versionCode' "$PROJECT_ROOT/android/app/build.gradle" | grep -o '[0-9]*')
  NEW_CODE=$((CURRENT_CODE + 1))
  sed -i "s/versionCode .*/versionCode $NEW_CODE/" "$PROJECT_ROOT/android/app/build.gradle"
fi

echo "✅ Version bumped to $NEW_VERSION"
