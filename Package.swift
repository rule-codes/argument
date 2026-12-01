// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "argument",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Argument", targets: ["Argument"]),

        .library(
            name: "Argument Foundation Integration",
            targets: ["Argument Foundation Integration"]
        ),
        .library(name: "Argument Test Support", targets: ["Argument Test Support"]),
    ],
    traits: [
        .trait(
            name: "Diagnostic",
            description: "Absorbed swift-argument-diagnostic APIs",
            enabledTraits: ["Index"]
        ),
        .trait(name: "Index", description: "Absorbed swift-argument-index APIs"),
        .trait(name: "Tagged", description: "Typed environment-variable names"),
        .trait(name: "Finite", description: "Enumerable flag names and help"),
        .trait(name: "Text", description: "Argument tokens with source ranges"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/diagnostic", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/text",
            branch: "main",
            traits: ["Byte"]
        ),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
    ],
    targets: [
        .testTarget(
            name: "Absorbed swift-argument-diagnostic Tests",
            dependencies: [
                .target(name: "Argument"),
                .product(
                    name: "Diagnostic",
                    package: "diagnostic"
                ),
            ],
            path: "Tests/Absorbed swift-argument-diagnostic"
        ),
        .testTarget(
            name: "Absorbed swift-argument-index Tests",
            dependencies: [
                .target(name: "Argument"),
                .product(
                    name: "Index",
                    package: "index"
                ),
                .product(
                    name: "Byte",
                    package: "byte"
                ),
                .product(
                    name: "Ordinal",
                    package: "ordinal"
                ),
                .product(
                    name: "Tagged",
                    package: "tagged"
                ),
            ],
            path: "Tests/Absorbed swift-argument-index"
        ),
        .target(
            name: "Argument",
            dependencies: [
                .product(
                    name: "Diagnostic",
                    package: "diagnostic"
                ),
                .product(
                    name: "Index",
                    package: "index"
                ),
                .product(
                    name: "Byte",
                    package: "byte"
                ),
                .product(
                    name: "Ordinal",
                    package: "ordinal"
                ),
                .product(
                    name: "Tagged",
                    package: "tagged"
                ),
                .product(
                    name: "Finite",
                    package: "finite"
                ),
                .product(name: "Text", package: "text"),
                .product(name: "Cardinal", package: "cardinal"),
            ],
            path: "Sources/Argument"
        ),

        .target(
            name: "Argument Foundation Integration",
            dependencies: [
                .target(name: "Argument")
            ],
            path: "Sources/Argument Foundation Integration"
        ),
        .target(
            name: "Argument Test Support",
            dependencies: [
                .target(name: "Argument")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Argument Tests",
            dependencies: [
                .target(name: "Argument"),
                .target(name: "Argument Test Support"),
            ],
            path: "Tests/Argument Tests"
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
