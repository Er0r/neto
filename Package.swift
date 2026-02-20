// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "neto",
    platforms: [.macOS(.v14)],
    dependencies: [
        // ⬇️ Add the main Vapor package
        .package(url: "https://github.com/vapor/vapor.git", from: "4.0.0"),
        .package(url: "https://github.com/vapor/fluent.git", from: "4.0.0"),
        .package(url: "https://github.com/vapor/fluent-postgres-driver.git", from: "2.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "neto",
            dependencies: [
                // ⬇️ Link Vapor to your target
                .product(name: "Vapor", package: "vapor"),
                .product(name: "Fluent", package: "fluent"),
                .product(name: "FluentPostgresDriver", package: "fluent-postgres-driver"),
            ],
            path: "Sources"
        ),
    ]
)