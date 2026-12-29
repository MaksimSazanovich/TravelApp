// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "Core",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "Core",
            targets: ["Core"]
        ),
    ],
    targets: [
        .target(
            name: "Core"
        ),

    ],
    swiftLanguageModes: [.v6]
)
