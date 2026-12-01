// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorContacts",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorContacts",
            targets: ["CapacitorContactsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorContactsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorContactsPlugin"),
        .testTarget(
            name: "CapacitorContactsPluginTests",
            dependencies: ["CapacitorContactsPlugin"],
            path: "ios/Tests/CapacitorContactsPluginTests")
    ]
)
