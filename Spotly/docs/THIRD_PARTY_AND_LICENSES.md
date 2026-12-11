# Third-Party Libraries, APIs, and Licensing

## Dependency inventory

No third-party packages, SDKs, frameworks, APIs, or dependency lockfiles are configured in the project at the time of this inventory. The Xcode target has no package product dependencies or linked external frameworks.

| Component | Use | Origin / licensing notes |
| --- | --- | --- |
| Swift / SwiftUI | Language and user interface | Apple development tools and SDK. Use is subject to Apple's Xcode and SDK agreement. |
| SwiftData | Local persistence for place records and saved state | Apple framework, included with the platform SDK. No external database service is configured. |
| Observation | Observable store state | Apple framework, included with the platform SDK. |
| UIKit | Convert SwiftUI colors to stored RGB components | Apple framework, included with the platform SDK. |
| SF Symbols | Interface and category glyphs | Apple system symbols, not separately bundled. Follow Apple's SF Symbols terms; symbols have use restrictions, including use in app icons and logos. |
| System fonts | Text rendering | No font files are bundled; SwiftUI uses platform fonts. |

## License and release checks

- Apple frameworks and SDKs are governed by Apple's applicable terms; they are not third-party open-source dependencies that need a vendored license file in this repository.
- Review the current [Xcode and Apple SDK agreement](https://www.apple.com/legal/sla/docs/xcode.pdf) and [SF Symbols guidance and terms](https://developer.apple.com/design/human-interface-guidelines/sf-symbols/) when preparing a release.
- There is no project `LICENSE` or `NOTICE` file. The app's own licensing/ownership terms should be supplied by the project owner if the client requires them.
- Recheck this inventory whenever packages, fonts, photos, APIs, or other external assets are introduced. Preserve each dependency's license and include required attributions/notices in the distributed app as applicable.
