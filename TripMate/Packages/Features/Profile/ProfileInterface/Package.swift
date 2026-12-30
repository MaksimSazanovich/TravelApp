// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "ProfileInterface",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "ProfileInterface",
            targets: ["ProfileInterface"]
        ),
    ],
    targets: [
        .target(
            name: "ProfileInterface"
        ),
    ],
    swiftLanguageModes: [.v6]
)
