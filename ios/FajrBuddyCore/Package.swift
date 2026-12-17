// swift-tools-version: 6.2
import PackageDescription

// FajrBuddy's logic, with no UI: Fajr and sunrise times, the window the alarm
// may be set in, and which alarms to schedule. Its tests run on the Mac with `swift test`.
let package = Package(
    name: "FajrBuddyCore",
    platforms: [.iOS(.v26), .macOS(.v15)],
    products: [.library(name: "FajrBuddyCore", targets: ["FajrBuddyCore"])],
    targets: [
        .target(name: "FajrBuddyCore"),
        .testTarget(name: "FajrBuddyCoreTests", dependencies: ["FajrBuddyCore"]),
    ]
)
