// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "SavedInterface",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "SavedInterface",
            targets: ["SavedInterface"]
        ),
    ],
    targets: [
        .target(
            name: "SavedInterface"
        ),
    ],
    swiftLanguageModes: [.v6]
)
