// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "MyTrips",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "MyTrips",
            targets: ["MyTrips"]
        ),
    ],
    dependencies: [
        .package(path: "../MyTripsInterface"),
    ],
    targets: [
        .target(
            name: "MyTrips",
            dependencies: ["MyTripsInterface"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
