//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct ValueTypeTests {

	// MARK: - Identifier

	@Test func identifierFromLiteral() {
		let id: HTML.Identifier = "main"

		#expect(id.rawValue == "main")
	}

	@Test func identifierFromRawValue() {
		let id = HTML.Identifier(rawValue: "main")

		#expect(id.rawValue == "main")
	}

	@Test func identifierAppending() {
		let base: HTML.Identifier = "field"

		#expect(base.appending("error").rawValue == "field-error")
		#expect(base.appending("error").appending("message").rawValue == "field-error-message")
		#expect(base.rawValue == "field")
	}

	@Test func identifierRendering() {
		let base: HTML.Identifier = "field"

		expect(p(.id(base.appending("hint"))) {}, #"<p id="field-hint"></p>"#)
	}

	#if DEBUG
	@Test func identifierRejectsEmptyString() async {
		await #expect(processExitsWith: .failure) {
			_ = HTML.Identifier(rawValue: "")
		}
	}

	@Test func identifierRejectsWhitespace() async {
		await #expect(processExitsWith: .failure) {
			_ = HTML.Identifier(rawValue: "a b")
		}
	}
	#endif

	// MARK: - Coordinates

	#if DEBUG
	@Test func coordinatesRejectEmptyWidth() async {
		await #expect(processExitsWith: .failure) {
			_ = HTML.Coordinates.rect(left: 10, top: 0, right: 10, bottom: 20)
		}
	}

	@Test func coordinatesRejectEmptyHeight() async {
		await #expect(processExitsWith: .failure) {
			_ = HTML.Coordinates.rect(left: 0, top: 20, right: 10, bottom: 20)
		}
	}

	@Test func coordinatesRejectNegativeRadius() async {
		await #expect(processExitsWith: .failure) {
			_ = HTML.Coordinates.circle(x: 0, y: 0, radius: -1)
		}
	}

	@Test func coordinatesRejectTooFewPoints() async {
		await #expect(processExitsWith: .failure) {
			_ = HTML.Coordinates.poly((0, 0), (40, 0))
		}
	}
	#endif

	// MARK: - Charset

	@Test func charsetUTF8() {
		#expect(HTML.Charset.utf8.rawValue == "UTF-8")
	}

	@Test func charsetFromLiteral() {
		let charset: HTML.Charset = "ISO-8859-1"

		#expect(charset.rawValue == "ISO-8859-1")
	}

	// MARK: - Autocomplete

	@Test func autocompleteValues() {
		#expect(HTML.Autocomplete.on.rawValue == "on")
		#expect(HTML.Autocomplete.off.rawValue == "off")
		#expect(HTML.Autocomplete.name.rawValue == "name")
		#expect(HTML.Autocomplete.username.rawValue == "username")
		#expect(HTML.Autocomplete.email.rawValue == "email")
		#expect(HTML.Autocomplete.currentPassword.rawValue == "current-password")
		#expect(HTML.Autocomplete.newPassword.rawValue == "new-password")
		#expect(HTML.Autocomplete.oneTimeCode.rawValue == "one-time-code")
		#expect(HTML.Autocomplete.tel.rawValue == "tel")
		#expect(HTML.Autocomplete.organization.rawValue == "organization")
	}

	@Test func autocompleteFromLiteral() {
		let autocomplete: HTML.Autocomplete = "email"

		#expect(autocomplete.rawValue == "email")
	}

	// MARK: - Boolean Literals

	@Test func booleanLiteralValues() {
		let editable: HTML.ContentEditable = true
		let notEditable: HTML.ContentEditable = false
		let current: ARIA.Current = true
		let notCurrent: ARIA.Current = false
		let popup: ARIA.HasPopup = true
		let noPopup: ARIA.HasPopup = false
		let pressed: ARIA.Pressed = true
		let notPressed: ARIA.Pressed = false
		let checked: ARIA.Checked = true
		let notChecked: ARIA.Checked = false

		#expect(editable == .enabled)
		#expect(notEditable == .disabled)
		#expect(current == .true)
		#expect(notCurrent == .false)
		#expect(popup == .true)
		#expect(noPopup == .false)
		#expect(pressed == .true)
		#expect(notPressed == .false)
		#expect(checked == .true)
		#expect(notChecked == .false)
	}
}
