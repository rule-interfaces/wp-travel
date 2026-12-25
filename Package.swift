// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "wp-travel",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "WP Travel", targets: ["WP Travel"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "Tagged", "ISO_4217", "ISO_8601"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Map"]),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/decimal", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-4217", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "WP Travel",
            dependencies: [
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON Tagged", package: "json"),
                .product(name: "JSON ISO 4217", package: "json"),
                .product(name: "JSON ISO 8601", package: "json"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Decimal", package: "decimal"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "WP Travel Tests",
            dependencies: [
                .target(name: "WP Travel"),
                .product(name: "JSON", package: "json"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Decimal", package: "decimal"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
