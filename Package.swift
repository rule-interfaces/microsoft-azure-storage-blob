// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "microsoft-azure-storage-blob",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Microsoft Azure Storage Blob", targets: ["Microsoft Azure Storage Blob"]),
        .library(name: "Microsoft Azure Storage Blob Batch", targets: ["Microsoft Azure Storage Blob Batch"]),
        .library(name: "Microsoft Azure Storage Blob HTTP Client", targets: ["Microsoft Azure Storage Blob HTTP Client"]),
        .library(name: "Microsoft Azure Storage Blob Test Support", targets: ["Microsoft Azure Storage Blob Test Support"]),
    ],
    traits: [
        .trait(name: "Batch", description: "Microsoft Azure Storage Blob Batch: the parts of a batch, each authorized, and the answer to each"),
        .trait(name: "HTTPClient", description: "Microsoft Azure Storage Blob HTTP Client: the account's endpoint and its key, token or shared access signature over http-client"),
        .trait(name: "Generator", description: "Microsoft Azure Storage Blob Generator: writes each Generated folder of Sources from the pinned description"),
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/microsoft-azure-storage",
            branch: "main",
            traits: [.trait(name: "HTTPClient", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "XML"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_4648", "IETF_RFC_9110", "IETF_RFC_9562", "Macros", "XML"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/xml", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/ietf-rfc-2046",
            branch: "main",
            traits: [.trait(name: "Coder", condition: .when(traits: ["Batch"]))]
        ),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/ietf-rfc-9112",
            branch: "main",
            traits: [.trait(name: "Coder", condition: .when(traits: ["Batch"]))]
        ),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
    ],
    targets: [
        .target(
            name: "Microsoft Azure Storage Blob Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "Form IETF RFC 4648", package: "form"),
                .product(name: "Form IETF RFC 9110", package: "form"),
                .product(name: "Form XML", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router XML", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "Microsoft Azure Storage", package: "microsoft-azure-storage"),
                .product(name: "XML", package: "xml"),
            ]
        ),
        .target(
            name: "Microsoft Azure Storage Blob Contracts 1",
            dependencies: [
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "Form IETF RFC 4648", package: "form"),
                .product(name: "Form IETF RFC 9110", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Form XML", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .target(name: "Microsoft Azure Storage Blob Types"),
                .product(name: "XML", package: "xml"),
            ]
        ),
        .target(
            name: "Microsoft Azure Storage Blob",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "Form IETF RFC 4648", package: "form"),
                .product(name: "Form IETF RFC 9110", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router XML", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "Interface", package: "interface"),
                .target(name: "Microsoft Azure Storage Blob Contracts 1"),
                .target(name: "Microsoft Azure Storage Blob Types"),
                .product(name: "XML", package: "xml"),
            ]
        ),
        .target(
            name: "Microsoft Azure Storage Blob Batch",
            dependencies: [
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Batch"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Batch"])),
                .product(name: "HTTP Router", package: "http-router", condition: .when(traits: ["Batch"])),
                .product(name: "HTTP Router Interface", package: "http-router", condition: .when(traits: ["Batch"])),
                .product(name: "IETF RFC 2046", package: "ietf-rfc-2046", condition: .when(traits: ["Batch"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Batch"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Batch"])),
                .product(name: "IETF RFC 9112", package: "ietf-rfc-9112", condition: .when(traits: ["Batch"])),
                .product(name: "Microsoft Azure Storage", package: "microsoft-azure-storage", condition: .when(traits: ["Batch"])),
                .target(name: "Microsoft Azure Storage Blob"),
                .target(name: "Microsoft Azure Storage Blob Types"),
            ]
        ),
        .target(
            name: "Microsoft Azure Storage Blob HTTP Client",
            dependencies: [
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Microsoft Azure Storage", package: "microsoft-azure-storage", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Microsoft Azure Storage HTTP Client", package: "microsoft-azure-storage", condition: .when(traits: ["HTTPClient"])),
                .target(name: "Microsoft Azure Storage Blob"),
            ]
        ),
        .target(
            name: "Microsoft Azure Storage Blob Test Support",
            dependencies: [
                .target(name: "Microsoft Azure Storage Blob")
            ]
        ),
        .executableTarget(
            name: "Microsoft Azure Storage Blob Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Microsoft Azure Storage Blob Batch Tests",
            dependencies: [
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Batch"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Batch"])),
                .product(name: "HTTP Router", package: "http-router", condition: .when(traits: ["Batch"])),
                .product(name: "IETF RFC 2046", package: "ietf-rfc-2046", condition: .when(traits: ["Batch"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Batch"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Batch"])),
                .product(name: "Microsoft Azure Storage", package: "microsoft-azure-storage", condition: .when(traits: ["Batch"])),
                .target(name: "Microsoft Azure Storage Blob"),
                .target(name: "Microsoft Azure Storage Blob Batch"),
                .target(name: "Microsoft Azure Storage Blob Types"),
            ]
        ),
        .testTarget(
            name: "Microsoft Azure Storage Blob HTTP Client Tests",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Microsoft Azure Storage", package: "microsoft-azure-storage"),
                .target(name: "Microsoft Azure Storage Blob"),
                .target(name: "Microsoft Azure Storage Blob HTTP Client"),
            ]
        ),
        .testTarget(
            name: "Microsoft Azure Storage Blob Test Support Tests",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Microsoft Azure Storage", package: "microsoft-azure-storage"),
                .target(name: "Microsoft Azure Storage Blob"),
                .target(name: "Microsoft Azure Storage Blob Test Support"),
                .target(name: "Microsoft Azure Storage Blob Types"),
                .product(name: "XML", package: "xml"),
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
