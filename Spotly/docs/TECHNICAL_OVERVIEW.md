# Spotly Technical Overview

## Application summary

Spotly is a native iOS app for discovering places to study, get coffee, read, eat, find budget-friendly options, and spend time outdoors. It is built with Swift and SwiftUI and targets iPhone and iPad.

## Architecture and data flow

- `Spotly/SpotlyApp.swift` is the app entry point. It creates a SwiftData model container and injects the app's store into the view hierarchy.
- `Spotly/ContentView.swift` defines the main tab navigation: Discover, Categories, Saved, and Profile.
- `Spotly/Views/` contains the SwiftUI screens and reusable interface components. Place artwork is drawn in SwiftUI; interface glyphs use SF Symbols.
- `Spotly/Models/Place.swift` defines the place and category types and provides the initial sample places.
- `Spotly/Models/SpotlyStore.swift` defines the SwiftData `PlaceRecord` model and the observable store used for loading places, searching, filtering, saving, and persisting updates.

The current data flow is local: sample places seed an empty store, screens read and filter the store, and changes to saved state are written to the on-device SwiftData database. The app does not currently connect to a remote API or backend.

## Technologies used

- **Swift 5** for application code.
- **SwiftUI** for screens, navigation, styling, and SwiftUI-drawn illustrations.
- **SwiftData** for local persistence.
- **Observation** for observable application state.
- **UIKit** for color conversion when serializing place colors.
- **SF Symbols** for system interface icons.
- **Xcode project and asset catalog** for iOS build settings and bundled resources.

The project sets an iOS deployment target of 26.2 and supports iPhone and iPad. It currently has no third-party package dependencies, custom font files, remote services, or environment-specific secrets.

## Related handoff documents

- [Install, build, run, and modify](INSTALL_BUILD_RUN_MODIFY.md)
- [Application assets](ASSETS.md)
- [Third-party libraries and licensing](THIRD_PARTY_AND_LICENSES.md)
- [Backend, database, and configuration](BACKEND_AND_CONFIGURATION.md)
