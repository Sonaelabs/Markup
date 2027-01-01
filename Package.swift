// swift-tools-version: 6.4
import PackageDescription

let package = Package(
	name: "markup",

	platforms: [
		.macOS(.v26),
	],

	products: [
		.library(name: "Markup", targets: ["Markup"]),
		.library(name: "HTML", targets: ["HTML"]),
		.library(name: "HTMX", targets: ["HTMX"]),
		.library(name: "OpenGraph", targets: ["OpenGraph"]),
		.library(name: "Sitemap", targets: ["Sitemap"]),
		.library(name: "SVG", targets: ["SVG"]),
	],

	targets: [
		.target(name: "Markup"),

		.target(name: "HTML", dependencies: [
			.target(name: "Markup"),
		]),

		.target(name: "HTMX", dependencies: [
			.target(name: "HTML"),
		]),

		.target(name: "OpenGraph", dependencies: [
			.target(name: "HTML"),
		]),

		.target(name: "Sitemap", dependencies: [
			.target(name: "Markup"),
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

		.testTarget(name: "HTMLTests", dependencies: [
			.byName(name: "Markup"),
			.byName(name: "HTML"),
		]),

		.testTarget(name: "HTMXTests", dependencies: [
			.byName(name: "HTML"),
			.byName(name: "HTMX"),
		]),

		.testTarget(name: "OpenGraphTests", dependencies: [
			.byName(name: "HTML"),
			.byName(name: "OpenGraph"),
		]),

		.testTarget(name: "SitemapTests", dependencies: [
			.byName(name: "Sitemap"),
		]),

		.testTarget(name: "SVGTests", dependencies: [
			.byName(name: "HTML"),
			.byName(name: "SVG"),
		]),

		.testTarget(name: "SnapshotTests", dependencies: [
			.byName(name: "HTML"),
			.byName(name: "HTMX"),
			.byName(name: "SVG"),
		], exclude: [
			"Snapshots",
		]),
	],
)
