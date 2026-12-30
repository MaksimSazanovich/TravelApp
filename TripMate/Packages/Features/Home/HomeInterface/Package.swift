// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "HomeInterface",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "HomeInterface",
            targets: ["HomeInterface"]
        ),
    ],
    targets: [
        .target(
            name: "HomeInterface"
        ),
    ],
    swiftLanguageModes: [.v6]
)
