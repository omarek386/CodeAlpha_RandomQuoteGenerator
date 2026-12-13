<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:21384A,50:396685,100:79ADAD&height=210&section=header&text=Random%20Quote%20Generator&fontSize=42&fontColor=FFFFFF&fontAlignY=38&desc=CodeAlpha%20App%20Development%20Internship%20%E2%80%A2%20Offline%20Flutter%20App&descSize=16&descAlignY=58&animation=fadeIn" alt="Random Quote Generator Banner" width="100%" />

<br />

[![Flutter](https://img.shields.io/badge/Flutter-Material%203-396685?style=for-the-badge&logo=flutter&logoColor=79ADAD&labelColor=21384A)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%5E3.10.4-396685?style=for-the-badge&logo=dart&logoColor=79ADAD&labelColor=21384A)](https://dart.dev)
[![Platforms](https://img.shields.io/badge/Targets-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-396685?style=for-the-badge&labelColor=21384A)](#tech-stack)
[![Offline Dataset](https://img.shields.io/badge/Quotes-20%20Offline-396685?style=for-the-badge&labelColor=21384A)](#features)
[![Version](https://img.shields.io/badge/Version-1.0.0%2B1-21384A?style=for-the-badge&labelColor=396685)](#project-structure)

<br />

<p>
  <a href="#overview"><strong>Overview</strong></a> &nbsp;·&nbsp;
  <a href="#features"><strong>Features</strong></a> &nbsp;·&nbsp;
  <a href="#tech-stack"><strong>Tech Stack</strong></a> &nbsp;·&nbsp;
  <a href="#architecture"><strong>Architecture</strong></a> &nbsp;·&nbsp;
  <a href="#getting-started"><strong>Getting Started</strong></a> &nbsp;·&nbsp;
  <a href="#project-structure"><strong>Project Structure</strong></a>
</p>

</div>

---

## Overview

**Random Quote Generator** (`code_alpha_random_quote_generator_app`) is a standalone, single-screen Flutter application built for the **CodeAlpha App Development Internship**. Designed for distraction-free reading, it renders curated software engineering and computer science quotes inside a dark glassmorphic card with smooth animated transitions, one-tap clipboard copying, and full offline operation.

Formal functional and non-functional requirements are documented in [`CodeAlpha_RandomQuoteGenerator_SRS.pdf`](./CodeAlpha_RandomQuoteGenerator_SRS.pdf).

### SRS Traceability

| Requirement | Specification | Implementation |
| :--- | :--- | :--- |
| **FR-1.1** | Display quote text and author attribution preceded by an em-dash (`—`) | Rendered in [`QuoteGeneratorScreen`](./lib/screens/quote_generator_screen.dart) with italicized quote typography and `— ${_currentQuote.author}` |
| **FR-1.2** | Guarantee an initial random quote before user input | `_generateRandomQuote(isInitial: true)` invoked inside `initState()` |
| **FR-2.1** | Accessible refresh trigger control | Primary **New Quote** `ElevatedButton.icon` with hover scale and glow shadow |
| **FR-2.2** | Smooth state refresh fetching a new quote | `setState()` updates `_currentIndex` inside an `AnimatedSwitcher` keyed by `ValueKey<int>(_currentIndex)` |
| **NFR-1.1** | Polished modern aesthetics & high contrast | Dark Material 3 theme (`#0F172A` base), ambient gradient & blurred glow layers, frosted glassmorphic card |
| **NFR-1.2** | Fluid responsiveness across mobile, tablet, and web | `SafeArea` → `Center` → `SingleChildScrollView` → `ConstrainedBox(maxWidth: 600)` |
| **NFR-2.1** | Offline local quote collection (15–20 quotes) | 20 compile-time constant `Quote` entries in [`lib/data/quotes_data.dart`](./lib/data/quotes_data.dart) |
| **NFR-2.2** | Instant interaction settlement | Zero-network local selection with 300 ms `FadeTransition` + `SlideTransition` |

---

## Features

- **Instant Initial Quote**: Intercepts `initState()` to load a random quote before the first frame paints, preventing empty initial screens.
- **Non-Repeating Consecutive Selection**: Uses `dart:math`'s `Random` with an index guard (`do ... while (nextIndex == _currentIndex)`) so consecutive presses of **New Quote** always display a different quote.
- **Animated Quote Transitions**: Wraps quote content in an `AnimatedSwitcher` (`300 ms`, `Curves.easeOutCubic` / `Curves.easeInCubic`) combining a `FadeTransition` and a subtle upward `SlideTransition` (`Offset(0.0, 0.08)` → `Offset.zero`).
- **One-Tap Copy to Clipboard**: Tapping the copy icon button formats the active quote as `"<text>" — <author>`, writes it via `Clipboard.setData`, clears any active snackbars, and shows a floating 2-second dark confirmation `SnackBar` (`"Quote copied to clipboard!"`).
- **Dark Glassmorphic UI**:
  - Enforces `ThemeMode.dark` with Material 3 (`useMaterial3: true`), `Colors.cyanAccent` seed color, `#0F172A` scaffold background, and matching transparent status bar / dark navigation bar via `SystemChrome.setSystemUIOverlayStyle`.
  - Layers a diagonal slate-to-indigo gradient (`#0F172A` → `#1E1B4B` → `#0F172A`), two blurred ambient glow circles (`ImageFiltered` with `ImageFilter.blur`), and a frosted glass card (`ClipRRect` + `BackdropFilter` at `sigmaX: 16, sigmaY: 16`).
- **Interactive Hover Micro-Interactions**: Both **Copy** and **New Quote** buttons use `MouseRegion` + `AnimatedScale` (`1.05×` over `150 ms`), with an intensified cyan box-shadow glow on the **New Quote** button while hovered.
- **Responsive Viewport Layout**: Adapts across narrow mobile screens and wider tablet/web/desktop windows via `SafeArea`, `SingleChildScrollView`, and a `600 px` max-width constraint.
- **Offline Curated Quote Dataset**: Bundles 20 computer science and software engineering quotes from notable figures including Steve Jobs, Linus Torvalds, Harold Abelson, Alan Kay, Grace Hopper, Kent Beck, Martin Fowler, Margaret Hamilton, Ada Lovelace, Donald Knuth, Tim Berners-Lee, Dennis Ritchie, Bjarne Stroustrup, Edsger W. Dijkstra, Alan Turing, Fred Brooks, and Robert C. Martin.
- **JSON-Ready Data Model**: Immutable `Quote` class includes `Quote.fromJson` and `toJson()` serialization helpers for future persistence or remote data integration.
- **Automated Widget Tests**: [`test/widget_test.dart`](./test/widget_test.dart) verifies initial quote and em-dash author rendering (`FR-1.2`) as well as non-repeating quote refresh on button tap (`FR-2.1` & `FR-2.2`).

---

## Tech Stack

| Layer | Technology | Details |
| :--- | :--- | :--- |
| **Framework** | ![Flutter](https://img.shields.io/badge/Flutter-Material%203-396685?style=flat-square&logo=flutter&logoColor=79ADAD&labelColor=21384A) | Cross-platform UI toolkit (`uses-material-design: true`) |
| **Language** | ![Dart](https://img.shields.io/badge/Dart-%5E3.10.4-396685?style=flat-square&logo=dart&logoColor=79ADAD&labelColor=21384A) | Null-safe SDK constraint defined in `pubspec.yaml` |
| **Core APIs** | `flutter/material`, `flutter/services`, `dart:math`, `dart:ui` | Material 3 widgets, `Clipboard`, `SystemChrome`, `Random`, `ImageFilter` |
| **UI Icons** | `cupertino_icons: ^1.0.8` + Material Icons | Included in `pubspec.yaml` dependencies |
| **Quality & Testing** | `flutter_test` SDK & `flutter_lints: ^6.0.0` | Widget tests + analyzer rules via `analysis_options.yaml` |
| **Scaffolded Targets** | Android, iOS, Web, Linux, macOS, Windows | Android uses Kotlin Gradle DSL (`build.gradle.kts`, Java/Kotlin 17); Web includes PWA `manifest.json` |

---

## Architecture

The application follows a lightweight, modular Flutter layout under `lib/`, separating app configuration, presentation/state management, static data, and data modeling with zero external runtime dependencies.

```mermaid
flowchart LR
    classDef navy fill:#21384A,stroke:#79ADAD,stroke-width:1.5px,color:#FFFFFF
    classDef blue fill:#396685,stroke:#79ADAD,stroke-width:1.5px,color:#FFFFFF
    classDef teal fill:#79ADAD,stroke:#21384A,stroke-width:1.5px,color:#0F172A

    Main["lib/main.dart<br/>SystemChrome + MyApp<br/>(Material 3 Dark Theme)"]:::navy
    Screen["lib/screens/quote_generator_screen.dart<br/>QuoteGeneratorScreen<br/>(StatefulWidget + AnimatedSwitcher)"]:::blue
    Data["lib/data/quotes_data.dart<br/>const quotes<br/>(20 Offline Quote Entries)"]:::teal
    Model["lib/models/quote.dart<br/>Quote Model<br/>(text, author, fromJson / toJson)"]:::navy
    Clipboard["flutter/services.dart<br/>Clipboard.setData + SnackBar"]:::blue

    Main -->|mounts home| Screen
    Screen -->|reads non-repeating index| Data
    Data -->|typed items| Model
    Screen -->|copies formatted quote| Clipboard
```

### Module Responsibilities

| File | Role |
| :--- | :--- |
| [`lib/main.dart`](./lib/main.dart) | Calls `WidgetsFlutterBinding.ensureInitialized()`, configures transparent status bar and `#0F172A` navigation bar via `SystemChrome`, and launches `MyApp` in dark Material 3 mode. |
| [`lib/screens/quote_generator_screen.dart`](./lib/screens/quote_generator_screen.dart) | Owns local screen state (`_currentQuote`, `_currentIndex`, `_isHoveredNew`, `_isHoveredCopy`), random non-repeating selection (`_generateRandomQuote`), clipboard copy (`_copyToClipboard`), ambient backdrop layers, glassmorphic card, and action controls. |
| [`lib/data/quotes_data.dart`](./lib/data/quotes_data.dart) | Exports compile-time constant `quotes` containing 20 `Quote` instances for offline access. |
| [`lib/models/quote.dart`](./lib/models/quote.dart) | Defines immutable `Quote(text, author)` with `Quote.fromJson(Map<String, dynamic>)` and `toJson()`. |

---

## Getting Started

### Prerequisites

- **Flutter SDK** bundling **Dart SDK `^3.10.4`** (see [`pubspec.yaml`](./pubspec.yaml))
- **Git**
- Target platform tooling for the device you want to run on (Android SDK / emulator, Xcode for iOS/macOS, Chrome for Web, or Linux/Windows desktop build tools)

### Installation & Setup

1. **Clone the repository**

   ```bash
   git clone https://github.com/omarek386/CodeAlpha_RandomQuoteGenerator.git
   cd CodeAlpha_RandomQuoteGenerator
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the application**

   ```bash
   # Run on the default connected device or emulator
   flutter run

   # Or target a specific platform
   flutter run -d chrome
   flutter run -d linux
   flutter run -d macos
   flutter run -d windows
   ```

### Testing & Static Analysis

Run the widget test suite and Dart analyzer to verify the setup:

```bash
# Execute widget tests in test/widget_test.dart
flutter test

# Run static analysis against analysis_options.yaml (flutter_lints)
flutter analyze
```

---

## Project Structure

```text
CodeAlpha_RandomQuoteGenerator/
├── lib/
│   ├── main.dart                             # App entrypoint, SystemChrome & Material 3 dark theme
│   ├── data/
│   │   └── quotes_data.dart                  # 20 curated offline software engineering quotes
│   ├── models/
│   │   └── quote.dart                        # Immutable Quote model (fromJson / toJson)
│   └── screens/
│       └── quote_generator_screen.dart       # Glassmorphic UI, randomizer & clipboard logic
├── test/
│   └── widget_test.dart                      # Widget tests for FR-1.2, FR-2.1, and FR-2.2
├── android/                                  # Android project configuration (Kotlin Gradle DSL)
├── ios/                                      # iOS Runner & Xcode project files
├── web/                                      # Web entrypoint, PWA manifest & icons
├── linux/                                    # Linux CMake desktop runner
├── macos/                                    # macOS Swift desktop runner
├── windows/                                  # Windows C++ / CMake desktop runner
├── CodeAlpha_RandomQuoteGenerator_SRS.pdf    # Software Requirements Specification (SRS)
├── analysis_options.yaml                     # Lint configuration (package:flutter_lints/flutter.yaml)
├── pubspec.yaml                              # Package metadata, SDK constraint & dependencies
├── pubspec.lock                              # Locked dependency versions
└── README.md                                 # Project documentation
```

---

<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:79ADAD,50:396685,100:21384A&height=100&section=footer" alt="Footer Wave" width="100%" />
</div>
