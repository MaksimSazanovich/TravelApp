// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "MyTripsInterface",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "MyTripsInterface",
            targets: ["MyTripsInterface"]
        ),
    ],
    targets: [
        .target(
            name: "MyTripsInterface"
        ),
    ],
    swiftLanguageModes: [.v6]
)
