// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "ExploreInterface",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "ExploreInterface",
            targets: ["ExploreInterface"]
        ),
    ],
    targets: [
        .target(
            name: "ExploreInterface"
        ),
    ],
    swiftLanguageModes: [.v6]
)
