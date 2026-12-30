// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "Data",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "Data",
            targets: ["Data"]
        ),
    ],
    targets: [
        .target(
            name: "Data"
        ),

    ],
    swiftLanguageModes: [.v6]
)
