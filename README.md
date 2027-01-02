# Reps

> **Maintenance mode.** Reps is maintained: bugs get fixed and it keeps up with new iOS versions, but no new features are planned. Pull requests are welcome.

Reps is a minimal iOS workout tracker that replaces a gym log in Apple Notes. A product by Levo Studio.

Reps is available on the [App Store](https://apps.apple.com/app/id6799562219). Reps is developed by Julius Grimm (Levo Studio) and published on the App Store through Marc Jörg Panse's developer account.

## Features

- Routines with an editable list of exercises
- Per-set logging of weight and reps, or reps only, with inline number entry
- Logged sets stay with the routine for the next session. There is no dated workout history, no stats and no streaks.
- Marking a set done starts a rest timer, shown as a pinned bar in the app and as a Live Activity on the Lock Screen
- A chime when the rest is over, also with the app in the background
- End-of-workout summary card that you can save to Photos
- App Shortcuts that open a specific routine
- Home Screen widget. The medium size lists up to three routines and opens one with a tap.

## Privacy

Reps has no account, no backend and no network code. Routines are stored on the device with SwiftData. Routine names are shared with the widget through an App Group on the same device. Saving the summary card asks for add-only access to Photos. The app and the widget each ship a privacy manifest (`PrivacyInfo.xcprivacy`).

## Requirements

- iOS 17.0 or later
- Xcode 26 or later (the app icon is an Icon Composer `.icon` file)
- Apple frameworks only, no third-party dependencies

## Build

1. Clone the repository.
2. Open `Reps.xcodeproj` in Xcode.
3. Select the `Reps` scheme and an iOS 17 simulator or a device.
4. Build and run.

The project has two targets: the `Reps` app and the `RepsWidgetExtension` widget extension. See [docs/architecture.md](docs/architecture.md) for the folder layout and signing notes.

## Website

The website at [reps.levo-studio.com](https://reps.levo-studio.com) lives in `site/`: static pages with no build step and no scripts. Every push to `main` that changes `site/` publishes it through GitHub Pages (`.github/workflows/pages.yml`).

## License

Reps is source-available under the [PolyForm Noncommercial License 1.0.0](LICENSE). It is not open source. You may use, change and share it for noncommercial purposes. Commercial use is not permitted. © 2027 Julius Grimm (Levo Studio).
