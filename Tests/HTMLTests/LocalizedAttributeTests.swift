//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct LocalizedAttributeTests {

	private let provider = StubProvider(strings: [
		"close": "Close",
		"people.remove": "Remove %@",
		"booking.search": "Search bookings",
		"booking.duration": "Duration",
		"booking.duration.short": "Dur.",
		"slider.value": "%@ of 5 stars",
		"slider.role": "rating",
		"site.description": "Booking for recording studios",
		"studio.photo": "Studio A with mixing console",
		"subtitles": "German",
		"unsafe": #"Say "hi" & <wave>"#,
	])

	// MARK: - Global attributes

	@Test func renderTitle() {
		expect(div(.title(localized: LocalizedText(key: "close"))) {}, #"<div title="Close"></div>"#, localizations: provider)
	}

	// MARK: - ARIA

	@Test func renderAriaLabel() {
		expect(button(.aria.label(localized: LocalizedText(key: "close"))) {}, #"<button aria-label="Close"></button>"#, localizations: provider)
	}

	@Test func renderAriaLabelWithArguments() {
		let label = LocalizedText(key: "people.remove", arguments: ["Alex"])

		expect(button(.aria.label(localized: label)) {}, #"<button aria-label="Remove Alex"></button>"#, localizations: provider)
	}

	@Test func renderAriaDescription() {
		expect(div(.aria.description("Opens a dialog")) {}, #"<div aria-description="Opens a dialog"></div>"#)
		expect(div(.aria.description(localized: LocalizedText(key: "booking.search"))) {}, #"<div aria-description="Search bookings"></div>"#, localizations: provider)
	}

	@Test func renderAriaPlaceholder() {
		expect(div(.aria.placeholder("Search")) {}, #"<div aria-placeholder="Search"></div>"#)
		expect(div(.aria.placeholder(localized: LocalizedText(key: "booking.search"))) {}, #"<div aria-placeholder="Search bookings"></div>"#, localizations: provider)
	}

	@Test func renderAriaRoleDescription() {
		expect(div(.aria.roleDescription("slide")) {}, #"<div aria-roledescription="slide"></div>"#)
		expect(div(.aria.roleDescription(localized: LocalizedText(key: "slider.role"))) {}, #"<div aria-roledescription="rating"></div>"#, localizations: provider)
	}

	@Test func renderAriaValueText() {
		let value = LocalizedText(key: "slider.value", arguments: [3])

		expect(div(.aria.valueText("3 of 5")) {}, #"<div aria-valuetext="3 of 5"></div>"#)
		expect(div(.aria.valueText(localized: value)) {}, #"<div aria-valuetext="3 of 5 stars"></div>"#, localizations: provider)
	}

	// MARK: - Element attributes

	@Test func renderAlt() {
		let alt = LocalizedText(key: "studio.photo")

		expect(img(.alt(localized: alt)), #"<img alt="Studio A with mixing console">"#, localizations: provider)
		expect(area(.alt(localized: alt)), #"<area alt="Studio A with mixing console">"#, localizations: provider)
		expect(input(.type(.image), .alt(localized: alt)), #"<input type="image" alt="Studio A with mixing console">"#, localizations: provider)
	}

	@Test func renderLabel() {
		let label = LocalizedText(key: "subtitles")

		expect(option(.label(localized: label)) {}, #"<option label="German"></option>"#, localizations: provider)
		expect(optgroup(.label(localized: label)) {}, #"<optgroup label="German"></optgroup>"#, localizations: provider)
		expect(track(.label(localized: label)), #"<track label="German">"#, localizations: provider)
	}

	@Test func renderPlaceholder() {
		let placeholder = LocalizedText(key: "booking.search")

		expect(input(.placeholder(localized: placeholder)), #"<input placeholder="Search bookings">"#, localizations: provider)
		expect(textarea(.placeholder(localized: placeholder)) {}, #"<textarea placeholder="Search bookings"></textarea>"#, localizations: provider)
	}

	@Test func omitNilPlaceholder() {
		let placeholder: LocalizedText? = nil

		expect(input(.type(.text), .placeholder(localized: placeholder)), #"<input type="text">"#, localizations: provider)
	}

	@Test func renderMetaContent() {
		let content = LocalizedText(key: "site.description")

		expect(meta(.name("description"), .content(localized: content)), #"<meta name="description" content="Booking for recording studios">"#, localizations: provider)
	}

	@Test func renderAbbr() {
		expect(th(.abbr("Dur.")) { "Duration" }, #"<th abbr="Dur.">Duration</th>"#)

		let node = th(.abbr(localized: LocalizedText(key: "booking.duration.short"))) {
			LocalizedText(key: "booking.duration")
		}
		expect(node, #"<th abbr="Dur.">Duration</th>"#, localizations: provider)
	}

	// MARK: - Escaping

	@Test func escapeResolvedValue() {
		let node = div(.title(localized: LocalizedText(key: "unsafe"))) {}

		expect(node, #"<div title="Say &quot;hi&quot; &amp; <wave>"></div>"#, localizations: provider)
	}

	@Test func escapeArguments() {
		let label = LocalizedText(key: "people.remove", arguments: [#"x" onmouseover="alert(1)"#])

		expect(button(.aria.label(localized: label)) {}, #"<button aria-label="Remove x&quot; onmouseover=&quot;alert(1)"></button>"#, localizations: provider)
	}

	// MARK: - Mixing

	@Test func mixLocalizedAndPlainAttributes() {
		let node = button(.id("close"), .aria.label(localized: LocalizedText(key: "close")), .disabled) {
			"×"
		}

		expect(node, #"<button id="close" aria-label="Close" disabled>×</button>"#, localizations: provider)
	}

	@Test func localizedTextAndAttributeTogether() {
		let node = button(.title(localized: LocalizedText(key: "close"))) {
			LocalizedText(key: "close")
		}

		expect(node, #"<button title="Close">Close</button>"#, localizations: provider)
	}

	// MARK: - Empty and text values

	@Test func emptyValueWritesNameOnly() {
		expect(input(.required), "<input required>")
	}

	@Test func emptyStringWritesEmptyValue() {
		expect(img(.alt("")), #"<img alt="">"#)
	}

	// MARK: - Missing provider

	@Test("Localized attributes without a provider stop in debug builds")
	func missingProviderAsserts() async {
		await #expect(processExitsWith: .failure) {
			_ = div(.title(localized: LocalizedText(key: "close"))) {}.write()
		}
	}
}
