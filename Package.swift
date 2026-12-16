// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Panes",
    // macOS 26 is the first release with the Liquid Glass APIs the UI is built on.
    platforms: [.macOS(.v26)],
    dependencies: [
        // One shared menu bar icon with the other MP Consulting menu bar apps.
        .package(url: "https://github.com/mp-consulting/menubar-kit.git", from: "0.3.1"),
    ],
    targets: [
        // Pure logic (grid geometry, shortcut strings, config, Divvy import): testable without a UI.
        .target(name: "PanesCore"),
        // The menu-bar app: hotkeys, grid panel, settings window, Accessibility window moves.
        .executableTarget(
            name: "Panes",
            dependencies: ["PanesCore", .product(name: "MPMenuBarKit", package: "menubar-kit")],
            linkerSettings: [.linkedFramework("Carbon")]
        ),
        .testTarget(name: "PanesCoreTests", dependencies: ["PanesCore"]),
    ]
)
