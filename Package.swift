// swift-tools-version: 6.4
import PackageDescription

let package = Package(
	name: "markup",

	platforms: [
		.macOS(.v26),
	],

	products: [
		.library(name: "Markup", targets: ["Markup"]),
		.library(name: "Localization", targets: ["Localization"]),
		.library(name: "HTML", targets: ["HTML"]),
		.library(name: "HTMX", targets: ["HTMX"]),
		.library(name: "SVG", targets: ["SVG"]),
	],

	targets: [
		.target(name: "Markup"),

		.target(name: "Localization", dependencies: [
			.target(name: "Markup"),
		]),

		.target(name: "HTML", dependencies: [
			.target(name: "Markup"),
		]),

		.target(name: "HTMX", dependencies: [
			.target(name: "HTML"),
		]),

		.target(name: "SVG", dependencies: [
			.target(name: "Markup"),
			.target(name: "HTML"),
		]),

		// MARK: - Test Targets

		.testTarget(name: "MarkupTests", dependencies: [
			.byName(name: "Markup")
		]),

		.testTarget(name: "LocalizationTests", dependencies: [
			.byName(name: "Localization"),
		], resources: [
			.copy("Resources"),
		]),

		.testTarget(name: "HTMLTests", dependencies: [
			.byName(name: "HTML"),
		]),

		.testTarget(name: "HTMXTests", dependencies: [
			.byName(name: "HTMX"),
		]),

		.testTarget(name: "SVGTests", dependencies: [
			.byName(name: "SVG"),
		]),
	],
)
