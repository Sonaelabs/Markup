//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import SVG
import Testing

struct LocalizationRenderingTests {

	private let provider = StubProvider(strings: [
		"icon.dashboard": "Dashboard",
		"unsafe": "Tom & <Jerry>",
	])

	@Test func renderLocalizedTitle() {
		let icon = svg(.viewBox(0, 0, 24, 24)) {
			title { LocalizedText(key: "icon.dashboard") }
		}

		#expect(icon.draw(localizations: provider) == #"<svg viewBox="0 0 24 24"><title>Dashboard</title></svg>"#)
	}

	@Test func escapeLocalizedTitle() {
		let icon = svg(.viewBox(0, 0, 24, 24)) {
			title { LocalizedText(key: "unsafe") }
		}

		#expect(icon.draw(localizations: provider) == #"<svg viewBox="0 0 24 24"><title>Tom &amp; &lt;Jerry&gt;</title></svg>"#)
	}

	@Test func drawWithoutProviderIsUnchanged() {
		let icon = svg(.viewBox(0, 0, 24, 24)) {
			rect(.x(1), .y(2), .width(3), .height(4))
		}
		let expected = #"<svg viewBox="0 0 24 24"><rect x="1" y="2" width="3" height="4" /></svg>"#

		#expect(icon.draw() == expected)
		#expect(icon.draw(localizations: provider) == expected)
	}
}

// MARK: -

private struct StubProvider: LocalizationProvider {

	let strings: [String: String]

	func resolve(_ text: consuming LocalizedText) -> String {
		strings[text.key] ?? text.key
	}
}
