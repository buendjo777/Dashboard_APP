// swift-tools-version:5.9
import PackageDescription

// DeskKit holds the theme, palettes, glass, motion and backdrop; Desk is the app. The portfolio has a DeskKit of its own, in Portfolio_APP.
// Warnings are errors, so the build stays warning-free.
let settings: [SwiftSetting] = [
    .enableUpcomingFeature("BareSlashRegexLiterals"),
    .unsafeFlags(["-warnings-as-errors"]),
]

let package = Package(
    name: "Desk",
    platforms: [.macOS(.v14)],
    targets: [
        .target(name: "DeskKit", path: "Sources/DeskKit", swiftSettings: settings),
        .executableTarget(name: "Desk", dependencies: ["DeskKit"], path: "Sources/Desk", swiftSettings: settings),
        .testTarget(name: "DeskTests", dependencies: ["Desk"], path: "Tests/DeskTests"),
    ]
)
