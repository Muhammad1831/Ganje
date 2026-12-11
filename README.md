<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/showroom/banner-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="docs/showroom/banner-light.svg" />
  <img src="docs/showroom/banner-light.svg" width="100%" alt="Ganje — Clean Architecture Flutter Foundation" />
</picture>

<p align="center">
  <a href="#architecture"><b>ARCHITECTURE ↓</b></a> &nbsp;·&nbsp;
  <a href="#visual-preview"><b>VISUAL PREVIEW ↓</b></a> &nbsp;·&nbsp;
  <a href="#quality-gates"><b>QUALITY GATES ↓</b></a> &nbsp;·&nbsp;
  <a href="#run-locally"><b>RUN LOCALLY ↓</b></a>
</p>

> **Status — Active Personal Project:** *Ganje* is my in-progress personal mobile application and **production Flutter 3.44 / Dart 3.12 architecture reference**. Its foundational vertical slice—strict four-layer Clean Architecture, Riverpod code generation, bilingual English/Persian localization, persistent theming, and automated test gates—is complete and actively being extended with core domain modules.

---

## Why This Repository Exists

Many Flutter portfolios showcase UI screens coupled directly to network calls. **Ganje** demonstrates how I structure long-lived, team-scale Flutter codebases from commit one:

- **Strict Four-Layer Isolation:** Pure-Dart `domain` entities, use cases, and repository contracts; `data` implementations over local/remote storage; `application` Riverpod codegen notifiers; and logic-free `presentation` widgets.
- **Compile-Time Safe State:** Uses `flutter_riverpod 3.4` + `riverpod_annotation` / `riverpod_generator 4.0` via `build_runner`—zero global mutable singletons.
- **Bilingual LTR / RTL Ready:** Generated localization delegates (`flutter gen-l10n` from `lib/l10n/app_en.arb` and `app_fa.arb`) with instant runtime switching between **English (LTR)** and **Persian (RTL)** plus **Light / Dark / System** themes persisted via `SharedPreferences`.
- **Mirrored Test Suite:** `test/` mirrors `lib/` 1-to-1 across unit tests (domain use cases & repositories) and widget tests (screens & app shell).

---

## Visual Preview

Real renders from the running Flutter application:

<p align="center">
  <img src="docs/showroom/home-en-light.png" width="34%" alt="Ganje home shell in English light mode" />
  <img src="docs/showroom/settings-en-dark.png" width="34%" alt="Ganje settings screen in English dark mode with runtime language and theme controls" />
</p>

<p align="center">
  <sub>Left: English Light theme shell · Right: English Dark theme settings slice driven by Riverpod codegen &amp; persisted preferences</sub>
</p>

---

## Architecture

```mermaid
flowchart LR
    View["presentation/\nScreens & Stateless Widgets"]
    App["application/\n@riverpod Notifiers & Providers"]
    Dom["domain/\nImmutable Entities · Use Cases · Repo Contracts"]
    Data["data/\nRepository Implementations & Data Sources"]

    View --> App
    App --> Dom
    Data -. implements .-> Dom
```

```text
lib/
├── l10n/                        # ARB localization sources (English & Persian) + generated delegates
├── src/
│   ├── home/
│   │   └── presentation/        # App shell entry view
│   ├── settings/
│   │   ├── domain/              # Immutable Settings entity, SettingsRepository contract, Load/Save use cases
│   │   ├── data/                # SharedPreferences repository implementation
│   │   ├── application/         # Riverpod code-generated SettingsNotifier & providers
│   │   └── presentation/        # SettingsScreen widget (zero business logic)
│   └── theme/                   # Material 3 Light & Dark ThemeData definitions
├── app.dart                     # Root ConsumerWidget wiring locale & theme streams
└── main.dart
test/                            # Strictly mirrors lib/ structure
```

---

## Quality Gates

Every slice in this repository is gated by non-negotiable engineering checks defined in [`AGENTS.md`](AGENTS.md):

1. `dart format --set-exit-if-changed .` — consistent formatting.
2. `flutter analyze` — **zero** warnings or lints (`flutter_lints 6.0`).
3. `flutter test --coverage` — unit tests for use cases and widget tests for screens.

---

## Run Locally

Requires **Flutter 3.44+ / Dart 3.12+**:

```bash
git clone https://github.com/Muhammad1831/Ganje.git
cd Ganje
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter run
```

---

## License & Contact

Released under the [MIT License](LICENSE).  
**Muhammad Saleh** — [Email](mailto:Muhammadsaleh1831@gmail.com) · [LinkedIn](https://www.linkedin.com/in/muhammad-saleh-95a80427b) · [GitHub](https://github.com/Muhammad1831)
