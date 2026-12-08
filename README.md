<h1 align="center">⚡ KINETIC ELITE ⚡</h1>

<p align="center"><strong>A Flutter BMI calculator that turns two numbers into a reading you can act on.</strong></p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android" />
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white" alt="iOS" />
</p>

<p align="center">
  <img src="https://komarev.com/ghpvc/?username=Ziad-Yaseen&label=Kinetic+Elite+Views&color=5315FF&style=flat-square" alt="Kinetic Elite views" />
</p>

---

## Overview

Kinetic Elite is a body mass index calculator built with Flutter for Android and iOS. It asks for the four things that matter (gender, height, weight, age), computes BMI in plain Dart, and shows the result as a number with a colour, a status label and a one-sentence explanation.

No accounts, no network calls, no tracking. The whole app runs offline.

<p align="center">
  <img src="./app_screenshot.png" alt="Kinetic Elite input screen" width="300" />
  <br>
  <em>The input screen: gender toggle, height slider, and single-unit steppers for weight and age.</em>
</p>

## Features

- **Gender selection.** Two large tappable cards (MALE / FEMALE), each with its own accent colour, so the current choice is visible at a glance.
- **Height slider.** Continuous input in centimetres with a live readout, so you never type a value you did not mean.
- **Weight and age steppers.** Dedicated plus/minus controls that move one unit at a time.
- **Colour-coded result screen.** The score sits inside a ring coloured by the BMI category, with a status label, a category icon and a short interpretation.
- **One palette for the whole app.** Every colour lives in `AppColors`; the category colours are returned by the calculator itself, so the UI and the logic can never drift apart.
- **Scales to the device.** Layout and text sizes are scaled from a 390 × 911 design frame with `flutter_screenutil`, so the same code holds up on a small phone and a large one.

## How the calculation works

The logic lives in one file, `lib/calculate/calculate_b_m_i.dart`, and uses the standard formula:

```text
BMI = weight (kg) / height (m)²
```

`CalculateBMI` takes an integer height in centimetres and weight in kilograms, stores the result, and exposes it through small getters:

| Member | Returns |
| --- | --- |
| `score` | the BMI rounded to one decimal, as a string |
| `getStatus()` | short label: `ATTENTION`, `OPTIMAL`, `ELEVATED`, `HIGH RISK` |
| `getHealthCategory()` | medical category name |
| `getInterpretation()` | one-sentence explanation for the user |
| `getThemeColor()` | the colour for this category |
| `getStatusIcon()` / `getCategoryIcon()` | the matching Material icons |

The category thresholds and their presentation:

| BMI | Status | Category | Colour | Icon |
| --- | --- | --- | --- | --- |
| below 18.5 | `ATTENTION` | Underweight | `#5AC8FA` | info |
| 18.5 – 24.9 | `OPTIMAL` | Normal Weight | `#00E5FF` | check circle |
| 25.0 – 29.9 | `ELEVATED` | Overweight | `#FF9F0A` | warning |
| 30.0 and above | `HIGH RISK` | Obesity | `#FF2A5F` | error |

These are the standard adult BMI ranges. Age is collected on the input screen and passed to the result screen, but it does not change the calculation yet.

## Tech stack

| Layer | What is used |
| --- | --- |
| Framework | Flutter (Dart SDK `^3.11.3`) |
| UI | Material widgets, custom components, no third-party UI kit |
| Calculation | Plain Dart, no dependencies |
| Responsive layout | `flutter_screenutil`, design frame 390 × 911 |
| Navigation | Named routes (`AppRoutes`) resolved by `RouterGenerator` |
| Splash screen | `flutter_native_splash` |
| App icons | `flutter_launcher_icons`, generated from `assets/icons/app_icon.png` |
| Fonts | Inter, Manrope and Plus Jakarta Sans, bundled in `assets/fonts/` |

## Project structure

```text
bmi_calc/
├── android/                      # Android host project
├── ios/                          # iOS host project
├── assets/
│   ├── fonts/                    # Inter, Manrope, Plus Jakarta Sans
│   ├── icons/                    # App icon and UI icons
│   ├── images/                   # Images bundled with the app
│   └── splash/                   # Splash screen artwork
├── lib/
│   ├── main.dart                 # Entry point, theme and screen setup
│   ├── calculate/
│   │   └── calculate_b_m_i.dart  # BMI formula, categories, colours, icons
│   ├── components/               # Reusable widgets: cards, slider, gender, ring
│   ├── routing/
│   │   ├── app_routes.dart       # Route names
│   │   └── router_generator.dart # Route builder
│   ├── screens/
│   │   ├── home.dart             # Input screen
│   │   └── result.dart           # Result screen
│   └── styling/
│       ├── app_colors.dart       # Colour palette
│       ├── app_fonts.dart        # Font family names
│       ├── app_styles.dart       # Text styles
│       └── theme_data.dart       # App theme
├── test/                         # Widget tests
├── app_screenshot.png            # Screenshot used in this README
└── pubspec.yaml
```

## Getting started

**Requirements:** Flutter 3.x with Dart 3.11 or newer, plus Android Studio for the Android build or Xcode for iOS.

```bash
git clone https://github.com/Ziad-Yaseen/bmi_calc.git
cd bmi_calc
flutter pub get
flutter run
```

Build a release:

```bash
flutter build apk --release     # Android
flutter build ios --release     # iOS, needs a Mac with Xcode
```

Run the tests:

```bash
flutter test
```

## Changing the look

- **Colours:** edit `lib/styling/app_colors.dart`. Every screen reads from it, so one edit changes the whole app.
- **Category colours:** edit `getThemeColor()` in `lib/calculate/calculate_b_m_i.dart`. The result ring, the category chip and the icons all follow it.
- **Text styles:** edit `lib/styling/app_styles.dart`, or the theme in `lib/styling/theme_data.dart`.

## Disclaimer

Kinetic Elite is an informational tool, not a medical device. BMI is a rough screening measure and says nothing about body composition, muscle mass or individual health. For anything that matters, talk to a doctor or a dietitian.

## Author

**Ziad Yaseen**, Flutter developer
GitHub: [@Ziad-Yaseen](https://github.com/Ziad-Yaseen)
