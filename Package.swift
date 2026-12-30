// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SwiftLearning",
    products: [
        .library(name: "SwiftLearning", targets: ["SwiftLearning"]),
    ],
    targets: [
        .target(
            name: "SwiftLearning",
            path: "SwiftLearning",
            exclude: [
                "SwiftLearningApp.swift",
                "RootView.swift",
                "LoginView.swift",
                "AdminHomeView.swift",
                "DeveloperHomeView.swift",
                "Assets.xcassets",
            ]
        ),
        .testTarget(
            name: "SwiftLearningTests",
            dependencies: ["SwiftLearning"],
            path: "SwiftLearningTests"
        ),
    ]
)
