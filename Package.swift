// swift-tools-version: 6.3
import PackageDescription

let package = Package(
	name: "Brygga",
	platforms: [
		// macOS 15.4 is the real floor:
		// - `.containerBackground(_:for: .window)` requires macOS 15.
		// - `isolated deinit` (SE-0371) requires macOS 15.4.
		// Policy: build for latest, raise the floor as needed, no
		// `@available` guards.
		.macOS("15.4"),
	],
	products: [
		.executable(name: "Brygga", targets: ["Brygga"]),
		.library(name: "BryggaCore", targets: ["BryggaCore"]),
	],
	targets: [
		// Domain logic (IRC protocol, models) — testable
		.target(
			name: "BryggaCore",
			path: "Sources/BryggaCore",
		),
		// App executable (SwiftUI views, @main)
		.executableTarget(
			name: "Brygga",
			dependencies: ["BryggaCore"],
			path: "Sources/Brygga",
		),
		.testTarget(
			name: "BryggaCoreTests",
			dependencies: ["BryggaCore"],
			path: "Tests",
		),
	],
)
