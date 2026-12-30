//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct ValueTypeTests {

	// MARK: - Identifier

	@Test func identifierFromLiteral() {
		let id: Identifier = "main"

		#expect(id.rawValue == "main")
	}

	@Test func identifierFromRawValue() {
		let id = Identifier(rawValue: "main")

		#expect(id.rawValue == "main")
	}

	@Test func identifierAppending() {
		let base: Identifier = "field"

		#expect(base.appending("error").rawValue == "field-error")
		#expect(base.appending("error").appending("message").rawValue == "field-error-message")
		#expect(base.rawValue == "field")
	}

	@Test func identifierRendering() {
		let base: Identifier = "field"

		expect(p(.id(base.appending("hint"))) {}, #"<p id="field-hint"></p>"#)
	}

	#if DEBUG
	@Test func identifierRejectsEmptyString() async {
		await #expect(processExitsWith: .failure) {
			_ = Identifier(rawValue: "")
		}
	}

	@Test func identifierRejectsWhitespace() async {
		await #expect(processExitsWith: .failure) {
			_ = Identifier(rawValue: "a b")
		}
	}
	#endif

	// MARK: - Charset

	@Test func charsetUTF8() {
		#expect(Charset.utf8.rawValue == "UTF-8")
	}

	@Test func charsetFromLiteral() {
		let charset: Charset = "ISO-8859-1"

		#expect(charset.rawValue == "ISO-8859-1")
	}

	// MARK: - Autocomplete

	@Test func autocompleteValues() {
		#expect(Autocomplete.on.rawValue == "on")
		#expect(Autocomplete.off.rawValue == "off")
		#expect(Autocomplete.name.rawValue == "name")
		#expect(Autocomplete.username.rawValue == "username")
		#expect(Autocomplete.email.rawValue == "email")
		#expect(Autocomplete.currentPassword.rawValue == "current-password")
		#expect(Autocomplete.newPassword.rawValue == "new-password")
		#expect(Autocomplete.oneTimeCode.rawValue == "one-time-code")
		#expect(Autocomplete.tel.rawValue == "tel")
		#expect(Autocomplete.organization.rawValue == "organization")
	}

	@Test func autocompleteFromLiteral() {
		let autocomplete: Autocomplete = "email"

		#expect(autocomplete.rawValue == "email")
	}

	// MARK: - Boolean Literals

	@Test func booleanLiteralValues() {
		let editable: ContentEditable = true
		let notEditable: ContentEditable = false
		let current: ARIA.Current = true
		let notCurrent: ARIA.Current = false
		let popup: ARIA.HasPopup = true
		let noPopup: ARIA.HasPopup = false
		let pressed: ARIA.Pressed = true
		let notPressed: ARIA.Pressed = false

		#expect(editable == .enabled)
		#expect(notEditable == .disabled)
		#expect(current == .true)
		#expect(notCurrent == .false)
		#expect(popup == .true)
		#expect(noPopup == .false)
		#expect(pressed == .true)
		#expect(notPressed == .false)
	}
}
