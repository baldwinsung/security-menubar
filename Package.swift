// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SecurityMenuBar",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "SecurityMenuBar", targets: ["SecurityMenuBar"])
    ],
    targets: [
        .executableTarget(name: "SecurityMenuBar", path: "Sources/SecurityMenuBar")
    ]
)
