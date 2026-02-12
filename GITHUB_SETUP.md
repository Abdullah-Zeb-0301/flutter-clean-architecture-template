# Setting Up the Template on GitHub

This guide explains how to publish the Muebly template as a public GitHub template repository.

---

## Step 1: Create a New Repository on GitHub

1. Go to [github.com/new](https://github.com/new)
2. Create a new repository named `flutter-clean-architecture-template` (or similar)
3. Make it **Public**
4. Do NOT initialize with README, .gitignore, or license (we have them)
5. Click **Create repository**

---

## Step 2: Push Current Project to GitHub

Assuming your local project is a git repository:

```bash
git remote add origin https://github.com/YOUR_USERNAME/flutter-clean-architecture-template.git
git branch -M main
git push -u origin main
```

---

## Step 3: Make it a Template Repository

1. Go to your repository on GitHub
2. Click **Settings**
3. Scroll to **Danger Zone**
4. Check the box: **Template repository**
5. Save

---

## Step 4: Update Repository Description

In your GitHub repository settings:

**Description:**
```
Production-ready Flutter template with Clean Architecture, BLoC/Cubit, and Mason feature scaffolding.
```

**Topics:** (Add these)
- flutter
- clean-architecture
- bloc
- cubit
- mason
- template
- starter-template

---

## Step 5: Update README.md

Rename `TEMPLATE_README.md` to `README.md`:

```bash
mv TEMPLATE_README.md README.md
git add README.md
git commit -m "docs: Rename template README"
git push
```

---

## Step 6: Add .gitignore for Flutter

Create `.gitignore` if it doesn't exist:

```
# Flutter
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
build/
coverage/
.fvm/
.fvm/flutter_sdk

# iOS
ios/Flutter/Flutter.podspec
ios/Flutter/Flutter.framework
ios/Flutter/Flutter.xcframework
ios/Flutter/Generated.xcconfig
ios/Flutter/ephemeral/

# Android
android/.gradle
android/local.properties
android/**/GeneratedPluginRegistrant.java
android/app/debug/
android/app/profile/
android/app/release/

# Web
web/

# Desktop
windows/
macos/
linux/

# Editor
.vscode/
.idea/
*.swp
*.swo
*~
.DS_Store

# Test
test/.dart_tool/
test/coverage/

# Environment
.env
.env.*
!.env.example
```

---

## Step 7: Add Repository Topics

On GitHub, in your repository page:
- Click **About** (gear icon)
- Add topics: `flutter`, `clean-architecture`, `bloc`, `cubit`, `mason`, `template`

---

## Usage for End Users

Users can now create a new project from your template:

### Option A: GitHub UI
1. Go to your template repository
2. Click **Use this template**
3. Choose a name and create
4. Clone the new repository
5. Run `./rename_project.sh my_project_name`

### Option B: Command Line
```bash
# Clone the template
git clone https://github.com/YOUR_USERNAME/flutter-clean-architecture-template.git my_project
cd my_project

# Rename project
./rename_project.sh my_project_name

# Install dependencies
flutter pub get

# Run
flutter run
```

---

## Updating the Template

When you make improvements to the template, push them to the main repo. Users can:

1. Create new projects from the updated template
2. Or manually cherry-pick changes into existing projects

---

## Optional: GitHub Actions for CI/CD

Add `.github/workflows/flutter_test.yml`:

```yaml
name: Flutter Tests

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.13.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
```

This runs tests automatically on every push.

---

## Optional: Add a License

Add `LICENSE` file (MIT License):

```
MIT License

Copyright (c) 2024 [Your Name]

Permission is hereby granted, free of charge, to any person obtaining a copy...
```

Then update the repository settings to show the license.

---

## Troubleshooting

### Script permissions error on Windows
If `./rename_project.sh` doesn't work on Windows, use:
```bash
bash rename_project.sh my_project_name
```

### Git clone issues
If you're cloning your own private template, ensure you have SSH keys set up:
```bash
git clone git@github.com:YOUR_USERNAME/flutter-clean-architecture-template.git
```

---

## Tips for Template Maintenance

- Keep the template up-to-date with latest Flutter/packages
- Document any breaking changes in CHANGELOG
- Test the rename script before each release
- Add example screens to showcase features
- Include a sample feature as reference
