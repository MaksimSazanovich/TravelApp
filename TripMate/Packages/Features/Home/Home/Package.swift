// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "Home",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "Home",
            targets: ["Home"]
        ),
    ],
    dependencies: [
        .package(path: "../HomeInterface")
    ],
    targets: [
        .target(
            name: "Home",
            dependencies: ["HomeInterface"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
