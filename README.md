# TripMate
This project was created during the iOS Internship.
TripMate is an iOS application for planning trips, exploring places, and managing saved items.

## Build & Run
In order to run the application you should follow these steps:

### Requirements
- Xcode 26.6+ (iOS 26.0+ / Swift 6)

### Run application
1. Open `TripMate/TripMate.xcodeproj`
2. Specify "Development Team" inside the "TripMate" target settings (only required for a physical device)
3. Select the "TripMate" scheme
4. Choose the device or simulator you desire to run the application on
5. Press `Cmd + R`

## How to Add a New Feature
Each feature is split into two separate local Swift packages so features only communicate through `*Interface` packages, while `App` wires up implementations.

1. **Create the feature folder structure**
   Create two local Swift packages under `TripMate/Packages/Features/<Feature>/`:
   - `<Feature>Interface` (public route enum and feature protocol)
   - `<Feature>` (implementation)

   In Xcode: `File` → `New` → `Package…`, save inside `TripMate/Packages/Features/<Feature>/`, and choose **Add to: Don't add to any project or workspace** (so they attach cleanly as local packages in step 3).

2. **Configure both `Package.swift` manifests**
   Ensure both packages declare iOS 26 and Swift 6:
   ```swift
   // swift-tools-version: 6.3

   import PackageDescription

   let package = Package(
       name: "<Feature>Interface",
       platforms: [.iOS(.v26)],
       products: [
           .library(name: "<Feature>Interface", targets: ["<Feature>Interface"]),
       ],
       targets: [
           .target(name: "<Feature>Interface"),
       ],
       swiftLanguageModes: [.v6]
   )
   ```

   In `<Feature>/Package.swift`, depend on its own interface package (and, if needed, other features' `*Interface` packages — **never** another feature's implementation):
   ```swift
   dependencies: [
       .package(path: "../<Feature>Interface"),
       // To communicate with another feature, depend ONLY on its Interface:
       // .package(path: "../../OtherFeature/OtherFeatureInterface"),
   ],
   targets: [
       .target(
           name: "<Feature>",
           dependencies: [
               "<Feature>Interface",
               // "OtherFeatureInterface",
           ]
       ),
   ],
   ```

3. **Attach both packages to the Xcode project**
   1. Select the root `TripMate` project in **Project Navigator (`Cmd + 1`)**
   2. Open **PROJECT → Package Dependencies** → **`+`** → **`Add Local…`**
   3. Select `<Feature>Interface` and add it to the `TripMate` target
   4. Repeat for `<Feature>`

4. **Define the interface and implementation**
   - In `<Feature>Interface/Sources/<Feature>Interface/`: declare `public enum <Feature>Route: Hashable, Sendable` and `public protocol <Feature>FeatureProviding: Sendable` with `@MainActor` view factory methods.
   - In `<Feature>/Sources/<Feature>/`: implement the protocol in `public struct <Feature>Feature` with `public init() {}` and keep internal views private/internal.

5. **Wire the feature in `App`**
   Import `<Feature>Interface` and `<Feature>` in `TripMate` (`ContentView` or your composition root / DI container) and connect it to the tab or navigation stack.

6. **Verify module isolation**
   Check that importing another feature's implementation does not compile:
   1. Temporarily add `import <OtherFeature>` inside `<Feature>`
   2. Switch the active scheme to `<Feature>` (not `TripMate`)
   3. Press `Cmd + Shift + K` (*Clean Build Folder*), then `Cmd + B` — it must fail with `unable to resolve module dependency: '<OtherFeature>'`
   4. Remove the temporary import and switch back to the `TripMate` scheme

   > **Note:** An incremental build of the `TripMate` scheme can falsely succeed because Xcode puts all `.swiftmodule` files into one shared `Build/Products/` directory. Always verify boundaries using the feature's own scheme after a clean build.
