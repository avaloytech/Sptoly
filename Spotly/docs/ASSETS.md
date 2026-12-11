# Application Assets

This inventory reflects the files currently present in `Spotly/Assets.xcassets` and the assets drawn or referenced by the Swift source.

| Asset type | Included asset or source | Notes |
| --- | --- | --- |
| App icon | `Spotly/Assets.xcassets/AppIcon.appiconset/Contents.json` | The catalog defines universal iOS icon slots, but no image filenames or icon artwork are supplied. Add the client's approved 1024×1024 icon artwork before release. |
| Accent color | `Spotly/Assets.xcassets/AccentColor.colorset/Contents.json` | Solid sRGB green: red 0.204, green 0.455, blue 0.200. |
| Place illustrations | `Spotly/Views/SceneArt.swift` and place color/symbol data in `Spotly/Models/Place.swift` | Generated in SwiftUI using shapes, gradients, and symbols; no separate illustration image files are present. |
| Interface icons | SF Symbols referenced by SwiftUI `systemImage` and `symbol` values | System-provided symbols; examples include `books.vertical.fill`, `cup.and.saucer.fill`, `bookmark.fill`, and `leaf.fill`. |
| Fonts | System font defaults via SwiftUI | No custom font files are bundled. |
| Other images, audio, video | None found | No standalone media assets are currently included. |

The asset catalog also contains its standard `Contents.json` metadata. If custom artwork, photos, or fonts are added later, record their source, creator, license/permission, and any required attribution here. Confirm that the app icon is original or properly licensed and follows Apple's applicable icon requirements; SF Symbols must not be used as an app icon or logo.
