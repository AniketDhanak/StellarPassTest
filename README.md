# Stellar Pass

A Flutter-based fitness and gym membership management application that provides role-specific dashboards for gym members and coaches.

## Features

### Member Dashboard
- **Balance Card** — displays Stellar Cash balance, Points, Referral code, and QR code
- **Referral Banner Carousel** — scrollable promotional banners with page indicators
- **Progress Alert** — nudges members to renew session packages before they expire
- **Exercise Reminder** — time-sensitive incentive to complete sessions and earn free extras
- **Package Sections** — Suggested and Popular packages with one-tap purchase flow

### Coach Dashboard
- **Performance Overview** — horizontally scrollable cards for Total Sessions, Total Fee, Total Bonus, and Total Regular members
- **Quick Balance Card** — compact view of Stellar Cash, Points, Referral code, and membership tier badge
- **Progress Card** — visual progress bar showing advancement toward the next coach level
- **Daily Income Chart** — 7-day income comparison with percentage growth indicator
- **Daily Session Chart** — monthly active-member trend chart

### General
- Role selector screen on launch — choose **Member** (standard bottom nav) or **Coach** (floating dark nav)
- Responsive layout adapts to screen width
- Material 3 theming with custom brand colors

## Tech Stack

| Layer | Library |
|---|---|
| State management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) ^8.1.3 |
| Value equality | [equatable](https://pub.dev/packages/equatable) ^2.0.5 |
| Charts | [fl_chart](https://pub.dev/packages/fl_chart) ^0.63.0 |
| Fonts | [google_fonts](https://pub.dev/packages/google_fonts) ^6.3.2 |
| SVG rendering | [flutter_svg](https://pub.dev/packages/flutter_svg) ^2.3.0 |
| Bottom navigation | [animated_bottom_navigation_bar](https://pub.dev/packages/animated_bottom_navigation_bar) ^1.4.0 |

## Project Structure

```
lib/
├── core/
│   ├── constants/        # Colors, text styles, asset paths
│   └── widgets/          # Shared responsive builder
├── features/
│   ├── layout/           # BLoC, entry screens, main shell
│   ├── member_home/      # Member dashboard page & widgets
│   └── coach_dashboard/  # Coach dashboard page & widgets
└── main.dart
```

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) **3.x** (Dart SDK `^3.10.4`)
- Xcode (for iOS / macOS builds)
- Android Studio / Android SDK (for Android builds)

Verify your environment:

```bash
flutter doctor
```

## Setup

1. **Clone the repository**

   ```bash
   git clone https://github.com/AniketDhanak/StellarPassTest.git
   cd stellar_pass
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**

   ```bash
   # Default device
   flutter run

   # Specific platform
   flutter run -d chrome          # Web
   flutter run -d macos           # macOS desktop
   flutter run -d <device-id>     # Android / iOS device
   ```

4. **List available devices**

   ```bash
   flutter devices
   ```

## Build

```bash
# Android APK
flutter build apk --release

# iOS (requires macOS + Xcode)
flutter build ios --release

# Web
flutter build web --release

# macOS
flutter build macos --release
```

## Running Tests

```bash
flutter test
```

## Supported Platforms

Android · iOS · Web · macOS · Linux · Windows
