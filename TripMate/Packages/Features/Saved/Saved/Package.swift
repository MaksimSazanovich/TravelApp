// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "Saved",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "Saved",
            targets: ["Saved"]
        ),
    ],
    dependencies: [
        .package(path: "../SavedInterface")
    ],
    targets: [
        .target(
            name: "Saved",
            dependencies: ["SavedInterface"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
