//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Markup
import Testing

struct AttributeRenderingTests {

	@Test func renderGlobalAttributes() {
		expect(p(.accessKey("f")) {}, #"<p accesskey="f"></p>"#)

		expect(input(.type(.text), .autocapitalize(.none)), #"<input type="text" autocapitalize="none">"#)
		expect(input(.type(.text), .autocapitalize(.sentences)), #"<input type="text" autocapitalize="sentences">"#)
		expect(input(.type(.text), .autocapitalize(.words)), #"<input type="text" autocapitalize="words">"#)
		expect(input(.type(.text), .autocapitalize(.characters)), #"<input type="text" autocapitalize="characters">"#)
		expect(div(.autocapitalize(.words)) {}, #"<div autocapitalize="words"></div>"#)

		expect(p(.autofocus) {}, #"<p autofocus></p>"#)

		expect(p(.class("foo", "bar")) {}, #"<p class="foo bar"></p>"#)

		expect(p(.contentEditable(true)) {}, #"<p contenteditable="true"></p>"#)
		expect(p(.contentEditable(false)) {}, #"<p contenteditable="false"></p>"#)
		expect(p(.contentEditable(.plainTextOnly)) {}, #"<p contenteditable="plaintext-only"></p>"#)

		expect(p(.data("foo", value: "bar")) {}, #"<p data-foo="bar"></p>"#)

		expect(p(.dir(.leftToRight)) {}, #"<p dir="ltr"></p>"#)
		expect(p(.dir(.rightToLeft)) {}, #"<p dir="rtl"></p>"#)
		expect(p(.dir(.automatic)) {}, #"<p dir="auto"></p>"#)

		expect(p(.draggable(true)) {}, #"<p draggable="true"></p>"#)
		expect(p(.draggable(false)) {}, #"<p draggable="false"></p>"#)

		expect(p(.enterKeyHint(.enter)) {}, #"<p enterkeyhint="enter"></p>"#)
		expect(p(.enterKeyHint(.done)) {}, #"<p enterkeyhint="done"></p>"#)
		expect(p(.enterKeyHint(.go)) {}, #"<p enterkeyhint="go"></p>"#)
		expect(p(.enterKeyHint(.next)) {}, #"<p enterkeyhint="next"></p>"#)
		expect(p(.enterKeyHint(.previous)) {}, #"<p enterkeyhint="previous"></p>"#)
		expect(p(.enterKeyHint(.search)) {}, #"<p enterkeyhint="search"></p>"#)
		expect(p(.enterKeyHint(.send)) {}, #"<p enterkeyhint="send"></p>"#)

		expect(p(.hidden) {}, #"<p hidden></p>"#)

		expect(p(.id("foo")) {}, #"<p id="foo"></p>"#)

		expect(p(.inert) {}, #"<p inert></p>"#)

		expect(p(.inputMode(.none)) {}, #"<p inputmode="none"></p>"#)
		expect(p(.inputMode(.text)) {}, #"<p inputmode="text"></p>"#)
		expect(p(.inputMode(.decimal)) {}, #"<p inputmode="decimal"></p>"#)
		expect(p(.inputMode(.numeric)) {}, #"<p inputmode="numeric"></p>"#)
		expect(p(.inputMode(.tel)) {}, #"<p inputmode="tel"></p>"#)
		expect(p(.inputMode(.search)) {}, #"<p inputmode="search"></p>"#)
		expect(p(.inputMode(.email)) {}, #"<p inputmode="email"></p>"#)
		expect(p(.inputMode(.url)) {}, #"<p inputmode="url"></p>"#)

		expect(p(.lang("de-DE")) {}, #"<p lang="de-DE"></p>"#)
		expect(p(.lang("en-AU")) {}, #"<p lang="en-AU"></p>"#)
		expect(p(.lang("ja")) {}, #"<p lang="ja"></p>"#)

		expect(p(.popover(.auto)) {}, #"<p popover="auto"></p>"#)
		expect(p(.popover(.hint)) {}, #"<p popover="hint"></p>"#)
		expect(p(.popover(.manual)) {}, #"<p popover="manual"></p>"#)

		expect(p(.popover) {}, #"<p popover></p>"#)

		expect(p(.spellcheck(true)) {}, #"<p spellcheck="true"></p>"#)
		expect(p(.spellcheck(false)) {}, #"<p spellcheck="false"></p>"#)

		expect(p(.tabIndex(13)) {}, #"<p tabindex="13"></p>"#)

		expect(p(.title("foo")) {}, #"<p title="foo"></p>"#)

		expect(p(.translate(true)) {}, #"<p translate="yes"></p>"#)
		expect(p(.translate(false)) {}, #"<p translate="no"></p>"#)
	}

	@Test func renderEscapedAttributes() {
		expect(p(.title(#"foo"<bar>&baz"#)) {}, #"<p title="foo&quot;<bar>&amp;baz"></p>"#)
	}

	@Test func renderMultipleAttributes() {
		expect(p(.id("foo"), .title("bar"), .hidden) {}, #"<p id="foo" title="bar" hidden></p>"#)
	}

	@Test func renderConditionalAttributes() {
		expect(p(.id("foo").when(true), .title("bar"), .hidden.when(false)) {}, #"<p id="foo" title="bar"></p>"#)
	}

	@Test func renderClassVariants() {
		expect(p(.class("foo bar")) {}, #"<p class="foo bar"></p>"#)
		expect(p(.class(["foo", "bar"])) {}, #"<p class="foo bar"></p>"#)
		expect(p(.class([String]())) {}, #"<p class=""></p>"#)
		expect(p(.class("foo", "bar", "baz")) {}, #"<p class="foo bar baz"></p>"#)
	}

	@Test func renderSlot() {
		expect(p(.slot("header")) {}, #"<p slot="header"></p>"#)
	}

	@Test func renderOptionalSpellcheck() {
		let enabled: Bool? = true
		let disabled: Bool? = false
		let unset: Bool? = nil

		expect(p(.spellcheck(enabled)) {}, #"<p spellcheck="true"></p>"#)
		expect(p(.spellcheck(disabled)) {}, #"<p spellcheck="false"></p>"#)
		expect(p(.spellcheck(unset)) {}, "<p></p>")
	}

	@Test func renderAppendedIdentifier() {
		let base: HTML.Identifier = "field"

		expect(p(.id(base.appending("error"))) {}, #"<p id="field-error"></p>"#)
	}

	@Test func renderEdgeCaseGlobalValues() {
		expect(p(.accessKey("ß")) {}, #"<p accesskey="ß"></p>"#)
		expect(p(.tabIndex(-1)) {}, #"<p tabindex="-1"></p>"#)
		expect(p(.tabIndex(0)) {}, #"<p tabindex="0"></p>"#)
		expect(p(.title("")) {}, #"<p title=""></p>"#)
		expect(p(.data("json", value: #"{"a":1}"#)) {}, #"<p data-json="{&quot;a&quot;:1}"></p>"#)
		expect(p(.data("multi-part", value: "")) {}, #"<p data-multi-part=""></p>"#)
	}

	#if DEBUG
	@Test func dataRejectsInvalidKey() async {
		await #expect(processExitsWith: .failure) {
			_ = Attribute<HTML.P>.data("a b", value: "")
		}
	}
	#endif

	@Test func renderGlobalAttributesOnVoidElement() {
		expect(img(.id("logo"), .class("brand"), .hidden), #"<img id="logo" class="brand" hidden>"#)
	}

	private func expect(_ html: some HTML.Node & Node , _ result: String, sourceLocation: SourceLocation = #_sourceLocation) {
		#expect(html.write() == result, sourceLocation: sourceLocation)
	}
}
