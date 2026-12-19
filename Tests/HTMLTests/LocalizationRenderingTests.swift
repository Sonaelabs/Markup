//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct LocalizationRenderingTests {

	private let provider = StubProvider(strings: [
		"login.title": "Sign in",
		"people.remove": "Remove %@",
		"booking.list.count": "%@ bookings",
		"booking.moved": "Moved %@ to %@",
		"unsafe": "Tom & <Jerry>",
	])

	// MARK: - Text

	@Test func renderLocalizedText() {
		expect(LocalizedText(key: "login.title"), "Sign in", localizations: provider)
	}

	@Test func renderInsideElement() {
		expect(h1 { LocalizedText(key: "login.title") }, "<h1>Sign in</h1>", localizations: provider)
	}

	@Test func renderNextToText() {
		let node = p {
			"Step 1: "
			LocalizedText(key: "login.title")
		}

		expect(node, "<p>Step 1: Sign in</p>", localizations: provider)
	}

	@Test func renderSeveralLocalizedTexts() {
		let node = ul {
			li { LocalizedText(key: "login.title") }
			li { LocalizedText(key: "people.remove", arguments: ["Alex"]) }
		}

		expect(node, "<ul><li>Sign in</li><li>Remove Alex</li></ul>", localizations: provider)
	}

	// MARK: - Arguments

	@Test func passStringArguments() {
		expect(LocalizedText(key: "people.remove", arguments: ["Alex"]), "Remove Alex", localizations: provider)
	}

	@Test func passIntegerArguments() {
		expect(LocalizedText(key: "booking.list.count", arguments: [3]), "3 bookings", localizations: provider)
	}

	@Test func passArgumentsInOrder() {
		let text = LocalizedText(key: "booking.moved", arguments: ["Mixing", "Studio A"])

		expect(text, "Moved Mixing to Studio A", localizations: provider)
	}

	// MARK: - Escaping

	@Test func escapeResolvedText() {
		expect(LocalizedText(key: "unsafe"), "Tom &amp; &lt;Jerry&gt;", localizations: provider)
	}

	@Test func escapeArguments() {
		let text = LocalizedText(key: "people.remove", arguments: ["<script>alert(1)</script>"])

		expect(text, "Remove &lt;script&gt;alert(1)&lt;/script&gt;", localizations: provider)
	}

	// MARK: - Provider

	@Test func providerDecidesForUnknownKeys() {
		expect(LocalizedText(key: "unknown.key"), "unknown.key", localizations: provider)
	}

	@Test func providerDoesNotChangeOtherNodes() {
		let node = div(.id("x")) {
			Comment("note")
			Raw("<b>raw</b>")
			"a & b"
		}
		let expected = #"<div id="x"><!-- note --><b>raw</b>a &amp; b</div>"#

		expect(node, expected)
		expect(node, expected, localizations: provider)
	}

	@Test func renderIntoCustomBufferWithProvider() {
		var renderer = HTMLRenderer(using: [UInt8](), localizations: provider)

		let node = p { LocalizedText(key: "login.title") }
		node.render(using: &renderer)

		#expect(renderer.read() == "<p>Sign in</p>")
	}

	@Test func renderWithReservedCapacityAndProvider() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0, localizations: provider)

		LocalizedText(key: "login.title").render(using: &renderer)

		#expect(renderer.read() == "Sign in")
	}

	@Test func rendererWithProviderIsSendable() {
		let renderer: any Sendable = HTMLRenderer<[UInt8]>(reservingCapacity: 0, localizations: provider)

		#expect(renderer is HTMLRenderer<[UInt8]>)
	}

	// MARK: - Missing provider

	@Test("Localized text without a provider stops in debug builds")
	func missingProviderAsserts() async {
		await #expect(processExitsWith: .failure) {
			_ = LocalizedText(key: "login.title").write()
		}
	}
}

// MARK: -

/// Looks up `key` and replaces each `%@` with the next argument, in order.
private struct StubProvider: LocalizationProvider {

	let strings: [String: String]

	func resolve(_ text: consuming LocalizedText) -> String {
		var result = strings[text.key] ?? text.key

		for argument in text.arguments {
			guard let range = result.firstRange(of: "%@") else { break }

			let replacement = switch argument {
				case .string(let value): value
				case .integer(let value): String(value)
			}
			result.replaceSubrange(range, with: replacement)
		}
		return result
	}
}
