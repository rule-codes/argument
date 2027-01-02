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
        .package(url: "https://github.com/rule-codes/pair", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Argument",
            dependencies: [
                .product(name: "Pair", package: "pair"),
                .product(name: "Diagnostic", package: "diagnostic", condition: .when(traits: ["Diagnostic"])),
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
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Tagged"])),
                .product(name: "Finite", package: "finite", condition: .when(traits: ["Finite"])),
                .product(name: "Text", package: "text", condition: .when(traits: ["Text"])),
                .product(name: "Cardinal", package: "cardinal"),
            ],
            path: "Sources/Argument"
        ),

        .target(
            name: "Argument Test Support",
            dependencies: [
                .target(name: "Argument"),
                .product(name: "Finite Test Support", package: "finite", condition: .when(traits: ["Finite"])),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Argument Tests",
            dependencies: [
                .target(name: "Argument"),
                .target(name: "Argument Test Support"),
                .product(name: "Diagnostic", package: "diagnostic", condition: .when(traits: ["Diagnostic"])),
                .product(name: "Index", package: "index"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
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
