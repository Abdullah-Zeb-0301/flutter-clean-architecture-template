#!/bin/bash

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if project name is provided
if [ -z "$1" ]; then
  echo -e "${RED}Error: Project name is required${NC}"
  echo "Usage: ./rename_project.sh <new_project_name>"
  echo "Example: ./rename_project.sh my_awesome_app"
  exit 1
fi

NEW_PROJECT_NAME="$1"

# Validate project name (lowercase, underscores, numbers)
if ! [[ "$NEW_PROJECT_NAME" =~ ^[a-z0-9_]+$ ]]; then
  echo -e "${RED}Error: Project name must be lowercase, contain only letters, numbers, and underscores${NC}"
  exit 1
fi

echo -e "${YELLOW}Renaming project from 'muebly' to '$NEW_PROJECT_NAME'...${NC}"

# 1. Check if we're in a Flutter project
if [ ! -f "pubspec.yaml" ]; then
  echo -e "${RED}Error: pubspec.yaml not found. Are you in a Flutter project directory?${NC}"
  exit 1
fi

# 2. Update pubspec.yaml
echo "Updating pubspec.yaml..."
sed -i '' "s/name: muebly/name: $NEW_PROJECT_NAME/g" pubspec.yaml
echo -e "${GREEN}✓ pubspec.yaml updated${NC}"

# 3. Rename ios project (if it exists)
if [ -d "ios/Runner.xcodeproj" ]; then
  echo "Updating iOS project..."
  # Update Runner.pbxproj
  find ios -name "*.pbxproj" -o -name "*.plist" | while read file; do
    sed -i '' "s/muebly/$NEW_PROJECT_NAME/g" "$file"
  done
  echo -e "${GREEN}✓ iOS project updated${NC}"
fi

# 4. Rename android project (if it exists)
if [ -d "android" ]; then
  echo "Updating Android project..."
  find android -type f \( -name "*.gradle" -o -name "*.xml" -o -name "*.properties" \) | while read file; do
    sed -i '' "s/muebly/$NEW_PROJECT_NAME/g" "$file"
  done
  echo -e "${GREEN}✓ Android project updated${NC}"
fi

# 5. Update Dart files
echo "Updating Dart imports..."
find lib -type f -name "*.dart" | while read file; do
  sed -i '' "s/package:muebly/package:$NEW_PROJECT_NAME/g" "$file"
  sed -i '' "s/muebly\//\/$NEW_PROJECT_NAME\//g" "$file"
done
echo -e "${GREEN}✓ Dart imports updated${NC}"

# 6. Update test files
if [ -d "test" ]; then
  echo "Updating test files..."
  find test -type f -name "*.dart" | while read file; do
    sed -i '' "s/package:muebly/package:$NEW_PROJECT_NAME/g" "$file"
  done
  echo -e "${GREEN}✓ Test files updated${NC}"
fi

# 7. Update mason.yaml if it exists
if [ -f "mason.yaml" ]; then
  echo "Updating mason.yaml..."
  sed -i '' "s/muebly/$NEW_PROJECT_NAME/g" mason.yaml
  echo -e "${GREEN}✓ mason.yaml updated${NC}"
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Project successfully renamed!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Next steps:"
echo "1. flutter pub get"
echo "2. flutter run"
echo ""
