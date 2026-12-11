# Install, Build, Run, and Modify Spotly

## Project requirements

- A Mac running a version of macOS that supports the installed Xcode.
- Xcode with the iOS SDK and Simulator installed. The project currently sets its iOS deployment target to **iOS 26.2**; use a matching or newer Xcode/SDK to build it as configured.
- No third-party package installation or environment file is required.

## Open and run in Xcode

1. Open `Spotly.xcodeproj` in Xcode.
2. Select the **Spotly** scheme and an iOS 26.2 (or newer) iPhone/iPad simulator, or connect a compatible device.
3. For a physical device, select a development team under **Signing & Capabilities** if Xcode requests one.
4. Choose **Product → Run** (⌘R).

The app creates its local SwiftData store on first launch and seeds it with the sample places in `Spotly/Models/Place.swift` when the store is empty.

## Build from Terminal

From the repository root, list available destinations and build for a simulator:

```sh
xcodebuild -list -project Spotly.xcodeproj
xcodebuild -project Spotly.xcodeproj -scheme Spotly \
  -destination 'generic/platform=iOS Simulator' build
```

To run the app, use Xcode's Run action or install and launch the built app in a booted simulator. For distribution to a device or App Store, configure signing and distribution settings in Xcode; the project currently uses automatic signing.

## Where to make changes

- **App entry point and persistence setup:** `Spotly/SpotlyApp.swift`
- **Tabs, shared theme, and app-level alerts:** `Spotly/ContentView.swift`
- **Place fields, categories, and demo content:** `Spotly/Models/Place.swift`
- **SwiftData model and saved-place/search/filter behavior:** `Spotly/Models/SpotlyStore.swift`
- **Screen and reusable view components:** `Spotly/Views/`
- **App icon, accent color, and any future bundled image assets:** `Spotly/Assets.xcassets/`
- **Xcode target settings and deployment target:** `Spotly.xcodeproj/project.pbxproj`

To add a place, update `Place.samples` in `Place.swift`. Existing installations seed sample records only when the database is empty, so editing sample values does not overwrite records already stored on a device. To add a bundled image, add it to the asset catalog and update the relevant SwiftUI view to use `Image("AssetName")`.

## Data and reset during development

Saved places are stored locally with SwiftData. There is no sign-in or sync service. To reset test data, delete the app from the simulator/device and reinstall it; this removes that installation's app data. Do this only when you intend to clear the local saved places.
