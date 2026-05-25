# Ashirwad Kathavate — Portfolio
**Flutter Developer Portfolio** — runs on Web, iOS, and Android.

---

## 🚀 Quick Start

### 1. Install dependencies
```bash
flutter pub get
```

### 2. Run locally (web)
```bash
flutter run -d chrome
```

### 3. Run on mobile
```bash
flutter run -d ios      # or android
```

---

## 📸 Adding More Screenshots

Drop your screenshots into `assets/images/` and update `lib/data/constants.dart`:

```dart
// In gridProjects list, replace null with your asset path:
assetImages: ['assets/images/burnrate_home.jpeg'],
```

Then register the new asset in `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/images/burnrate_home.jpeg
```

---

## 🌐 Deploy to Firebase Hosting

### First time setup
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Init (choose "Hosting", set public dir to "build/web")
firebase init
```

### Build & Deploy
```bash
flutter build web --release --web-renderer canvaskit
firebase deploy
```

Your site will be live at `https://YOUR-PROJECT-ID.web.app`

---

## 🌐 Deploy to GitHub Pages (Free Alternative)

```bash
# Build
flutter build web --release --base-href "/your-repo-name/"

# Push build/web contents to gh-pages branch
cd build/web
git init
git add .
git commit -m "deploy"
git push -f git@github.com:yourusername/your-repo-name.git main:gh-pages
```

---

## ✏️ Customise

| What | Where |
|---|---|
| Your name, role, bio | `lib/sections/hero_section.dart` |
| All projects & stack | `lib/data/constants.dart` |
| Skills list | `lib/data/constants.dart` |
| Contact links (email, GitHub, LinkedIn) | `lib/data/constants.dart` → `contactLinks` |
| Colors & fonts | `lib/data/constants.dart` → `AKColors` |
| Screenshots | `assets/images/` |

---

## 📦 Tech Stack Used
- **Flutter** + **Dart**
- `google_fonts` — Sora + Space Mono
- `flutter_animate` — entrance animations
- `url_launcher` — contact links
- `visibility_detector` — scroll-triggered animations
