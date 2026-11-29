# Architecture

Reps is a SwiftUI app with a widget extension. It uses Apple frameworks only.

## Targets

| Target | Folder | Purpose |
| --- | --- | --- |
| `Reps` | `Reps/` | The app |
| `RepsWidgetExtension` | `RepsWidget/` | Rest-timer Live Activity and Home Screen widget |

Both targets use folder-synchronized groups, so every file in a target's folder is part of that target.

## Project structure

```
Reps/
  Activities/   Live Activity attributes (app copy)
  Export/       Renders the summary card and saves it to Photos
  Input/        Keyboard idle dismissal
  Intents/      App Intents, App Shortcuts and deep-link routing
  Models/       SwiftData models (Routine, Exercise, SetEntry, SavedExercise),
                exercise catalog, in-memory set completion, model container,
                routine names shared with the widget
  Theme/        Design tokens
  Timer/        Rest timer, notifications and rest-over sound
  Views/        SwiftUI screens
  RestComplete.caf   Rest-over chime
  PrivacyInfo.xcprivacy   Privacy manifest of the app
RepsWidget/     Widget extension: Live Activity, Home Screen widget and its
                own copy of the Live Activity attributes and its
                own privacy manifest
Config/Info.plist   Extra Info.plist keys for the app (background audio)
```

`RestActivityAttributes.swift` exists twice, once per target. ActivityKit matches the two by name, so keep both copies identical.

## Data

- Routines, exercises and logged sets are stored on the device with SwiftData.
- Which sets are marked done is kept in memory only and cleared when a workout ends.
- The app writes the list of routine names to the App Group `group.levo-studio.reps-lift-tracker` so the widget can show them.

## Rest timer

Marking a set done starts the rest timer. `RestTimerController` drives the in-app bar, the Live Activity and a local notification for when the rest ends. While a rest runs, `SoundPlayer` keeps a silent, mix-with-others audio session active so the chime can play on time in the background. This is why the app declares the `audio` background mode in `Config/Info.plist`. If the session cannot be held, the local notification covers the backgrounded case.

## Signing

The project is set up for the Levo Studio team. To build for a device with your own Apple ID, change:

- the development team of both targets
- the bundle identifiers (`levo-studio.reps-lift-tracker` and `levo-studio.reps-lift-tracker.RepsWidget`)
- the App Group in `Reps.entitlements`, `RepsWidget.entitlements` and the `appGroup` constants in `Reps/Models/SharedRoutines.swift` and `RepsWidget/RepsQuickWidget.swift`
