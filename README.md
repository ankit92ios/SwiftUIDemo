# SwiftUIDemo

A SwiftUI sample project showcasing a variety of UI components, state management patterns, and navigation techniques available in SwiftUI.

## Features

- **Timer** — Live countdown/countup timer built with SwiftUI
- **@ObservedObject vs @StateObject** — Demonstrates the key differences between the two property wrappers and when to use each
- **PickerView** — Custom picker implementations in SwiftUI
- **Player List** — Displays a dynamic list of players using `List`
- **Login Screen UI** — A polished login screen built entirely in SwiftUI
- **TabView** — Tab-based navigation using `TabView`
- **View Preferences** — Using `PreferenceKey` to pass data up the view hierarchy (see [The Magic of View Preferences in SwiftUI](https://swiftwithmajid.com/2020/01/15/the-magic-of-view-preferences-in-swiftui/))

## Requirements

| Tool        | Version    |
|-------------|------------|
| Xcode       | 13.0+      |
| Swift       | 5.5+       |
| iOS         | 15.0+      |
| macOS       | 12.0+      |

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/SwiftUIDemo.git
   ```
2. Open the project in Xcode:
   ```bash
   open SwiftUIDemo/SwiftUIDemo.xcodeproj
   ```
3. Select a simulator or connected device and press **Run** (`⌘R`).

## Project Structure

```
SwiftUIDemo/
├── SwiftUIDemo.xcodeproj/   # Xcode project file
└── SwiftUIDemo/
    ├── SwiftUIDemoApp.swift  # App entry point
    ├── ContentView.swift     # Root view
    └── Info.plist            # App configuration
```

## ToDo

- [ ] Add unit and UI tests
- [ ] Add NavigationStack examples (iOS 16+)
- [ ] Add async/await & Combine integration examples

## License

This project is available under the MIT License. See the [LICENSE](LICENSE) file for details.
