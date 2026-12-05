// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "jsonrpc-org-json-rpc",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "JSONRPC JSON RPC",
            targets: ["JSONRPC JSON RPC"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main")
    ],
    targets: [
        .target(
            name: "JSONRPC JSON RPC",
            dependencies: [
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259")
            ]
        ),
        .testTarget(
            name: "JSONRPC JSON RPC Tests",
            dependencies: [
                .target(name: "JSONRPC JSON RPC"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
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
