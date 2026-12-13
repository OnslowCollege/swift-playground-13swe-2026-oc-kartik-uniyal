
 // swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "SwiftPlayground",
    targets: [
        .systemLibrary(
            name: "CSQLite",
            pkgConfig: "sqlite3",
            providers: [.apt(["libsqlite3-dev"])]
        ),
        .executableTarget(
            name: "SwiftPlayground",
            dependencies: ["CSQLite"]
        ),
    ]
)
