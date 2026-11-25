// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Interfaces",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "Interfaces",
            targets: ["Interfaces"]
        ),
        .executable(
            name: "gm",
            targets: [
                "gm",
            ]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/leviouwendijk/plate.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Primitives.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Schema.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Macros.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Indentation.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/ANSI.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Arguments.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Difference.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Processes.git",
            branch: "master"
        ),
        .package(url: "https://github.com/swift-lco/Readers.git", branch: "master"),
        .package(url: "https://github.com/swift-lco/Writers.git", branch: "master"),
        .package(url: "https://github.com/swift-lco/Version.git", branch: "master"),
    ],
    targets: [
        .target(
            name: "Interfaces",
            dependencies: [
                .product(name: "plate", package: "plate"),
                .product(name: "Primitives", package: "Primitives"),
                .product(name: "Schema", package: "Schema"),
                .product(name: "Macros", package: "Macros"),
                .product(name: "Indentation", package: "Indentation"),
                .product(name: "Arguments", package: "Arguments"),
                .product(name: "Difference", package: "Difference"),
                .product(name: "Processes", package: "Processes"),
                .product(name: "Version", package: "Version"),
            ],
            resources: [
                .process("Resources")
            ],
        ),
        .executableTarget(
            name: "gm",
            dependencies: [
                "Interfaces",
                .product(name: "ANSI", package: "ANSI"),
                .product(name: "Arguments", package: "Arguments"),
                .product(name: "Readers", package: "Readers"),
                .product(name: "Writers", package: "Writers"),
                .product(name: "Version", package: "Version"),
            ],
            path: "Sources/GitManagerCLI"
        ),
    ]
)

for target in package.targets {
    switch target.type {
    case .regular, .executable, .test, .macro:
        var settings = target.swiftSettings ?? []

        settings.append(
            .treatAllWarnings(as: .error)
        )

        settings.append(
            .unsafeFlags(
                [
                    "-continue-building-after-errors"
                ]
            )
        )

        target.swiftSettings = settings

    case .plugin, .system, .binary:
        break

    @unknown default:
        break
    }
}
