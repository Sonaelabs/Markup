//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
import HTML

struct ElementTests {

	@Test func renderElementWithAttributesAndContent() {
		expect(div(.id("a"), .class("b")) { p { "x" } }, #"<div id="a" class="b"><p>x</p></div>"#)
	}

	@Test func renderElementWithOptionalAttributesAndContent() {
		expect(div(.id("a"), .title("t").when(false), .spellcheck(nil), .hidden.when(true)) { "x" }, #"<div id="a" hidden>x</div>"#)
	}

	@Test func renderElementWithMultipleChildren() {
		expect(p { "a"; "b" }, "<p>ab</p>")
	}

	@Test func renderElementWithoutContent() {
		expect(div(.id("a")), #"<div id="a"></div>"#)
		expect(div(.id("a"), .class("b")), #"<div id="a" class="b"></div>"#)
	}

	@Test func renderElementWithoutContentAndOptionalAttributes() {
		expect(div(.id("a"), .hidden.when(false)), #"<div id="a"></div>"#)
		expect(div(.hidden.when(false)), "<div></div>")
	}

	@Test func renderElementAttributeOrder() {
		expect(p(.title("t"), .id("i"), .class("c"), .hidden) {}, #"<p title="t" id="i" class="c" hidden></p>"#)
	}

	// MARK: - Void Elements

	@Test func renderVoidElementWithAttributes() {
		expect(img(.src("a.png"), .alt("A")), #"<img src="a.png" alt="A">"#)
	}

	@Test func renderVoidElementWithOptionalAttributes() {
		expect(input(.type(.text), .placeholder(nil), .value(nil), .required.when(true)), #"<input type="text" required>"#)
		expect(input(.disabled.when(false)), "<input>")
	}

	// MARK: - Script

	@Test func renderScriptWithAttributes() {
		expect(script(.src("/app.js"), .defer), #"<script src="/app.js" defer></script>"#)
		expect(script(.src("/app.js"), .async.when(false)), #"<script src="/app.js"></script>"#)
	}
}
