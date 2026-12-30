//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct HTMLRendererTests {

	@Test func renderIntoCustomBuffer() {
		var renderer = HTMLRenderer(using: RecordingBuffer())

		let node = p(.id("x")) { "a & b" }
		node.render(using: &renderer)

		let buffer = renderer.finish()
		let result = String(decoding: buffer.bytes, as: UTF8.self)

		#expect(result == #"<p id="x">a &amp; b</p>"#)
	}

	@Test func renderAppendsToExistingBuffer() {
		var renderer = HTMLRenderer(using: Array("<!DOCTYPE html>".utf8))

		let node = html {}
		node.render(using: &renderer)

		#expect(renderer.read() == "<!DOCTYPE html><html></html>")
	}

	@Test func renderWithReservedCapacity() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		let node = Text("abc")
		node.render(using: &renderer)

		#expect(renderer.read() == "abc")
	}

	@Test func renderBeyondDefaultCapacity() {
		let content = String(repeating: "a", count: 10_000)

		#expect(Text(content).write() == content)
		#expect(p { Text(content) }.write() == "<p>" + content + "</p>")
	}

	@Test func rendererIsSendable() {
		let renderer: any Sendable = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		#expect(renderer is HTMLRenderer<[UInt8]>)
	}

	// MARK: - Tags

	@Test func renderStartTagWithTerminator() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		renderer.append(start: HTML.Br.self, attributes: [], terminator: " /")

		#expect(renderer.read() == "<br />")
	}

	@Test func renderStartTagWithAttributesAndTerminator() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		renderer.append(start: HTML.Br.self, attributes: [.class("x"), .hidden], terminator: " /")

		#expect(renderer.read() == #"<br class="x" hidden />"#)
	}

	@Test func renderStartTagWithoutTerminator() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		renderer.append(start: HTML.Div.self, attributes: [.id("x")], terminator: nil)

		#expect(renderer.read() == #"<div id="x">"#)
	}

	@Test func renderEndTag() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		renderer.append(end: HTML.Div.self)

		#expect(renderer.read() == "</div>")
	}

	@Test func renderCommentDirectly() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		renderer.append(comment: "note")

		#expect(renderer.read() == "<!-- note -->")
	}

	// MARK: - Attributes

	@Test func renderValuelessAttribute() {
		expect(p(.hidden) {}, "<p hidden></p>")
	}

	@Test func renderEmptyAttributeValue() {
		expect(p(.title("")) {}, #"<p title=""></p>"#)
	}

	@Test func renderEscapedAttributeValues() {
		expect(p(.title(#"""#)) {}, #"<p title="&quot;"></p>"#)
		expect(p(.title("&")) {}, #"<p title="&amp;"></p>"#)
		expect(p(.title(#"&"&"#)) {}, #"<p title="&amp;&quot;&amp;"></p>"#)
		expect(p(.title("&amp;")) {}, #"<p title="&amp;amp;"></p>"#)
		expect(p(.title("a & b")) {}, #"<p title="a &amp; b"></p>"#)
	}

	@Test func renderUnescapedAttributeCharacters() {
		expect(p(.title("<a href='x'>")) {}, #"<p title="<a href='x'>"></p>"#)
		expect(p(.title(">")) {}, #"<p title=">"></p>"#)
	}

	@Test func renderMultiByteAttributeValues() {
		expect(p(.title("café — 日本語 🎉")) {}, #"<p title="café — 日本語 🎉"></p>"#)
	}

	/// Pins the current behavior: attribute names are written without escaping.
	@Test func renderUnescapedAttributeNames() {
		expect(p(.data("a&b", value: "c")) {}, #"<p data-a&b="c"></p>"#)
	}

	@Test func renderDuplicateAttributeWithFalseCondition() {
		expect(p(.class("a"), .class("b").when(false)) {}, #"<p class="a"></p>"#)
	}

	#if DEBUG
	@Test func rejectsDuplicateAttributes() async throws {
		let result = await #expect(processExitsWith: .failure, observing: [\.standardErrorContent]) {
			_ = p(.class("a"), .id("x"), .class("b")) {}.write()
		}

		let message = String(decoding: try #require(result).standardErrorContent, as: UTF8.self)

		#expect(message.contains("The element `p` must not have more than one `class` attribute"))
	}

	@Test func rejectsDuplicateAttributeWithTrueCondition() async {
		await #expect(processExitsWith: .failure) {
			_ = p(.class("a"), .class("b").when(true)) {}.write()
		}
	}

	@Test func rejectsDuplicateValuelessAttributesOnVoidElement() async {
		await #expect(processExitsWith: .failure) {
			_ = img(.hidden, .hidden).write()
		}
	}
	#endif
}

// MARK: -

private struct RecordingBuffer: HTMLBuffer {
	var bytes: [UInt8] = []

	mutating func append(_ byte: UInt8) {
		bytes.append(byte)
	}

	mutating func append(contentsOf bytes: some Sequence<UInt8>) {
		self.bytes.append(contentsOf: bytes)
	}
}
