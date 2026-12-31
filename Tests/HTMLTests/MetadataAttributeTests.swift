//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct MetadataAttributeTests {

	// MARK: - Metadata

	@Test func renderCharset() {
		expect(meta(.charset(.utf8)), #"<meta charset="UTF-8">"#)
		expect(meta(.charset("ISO-8859-1")), #"<meta charset="ISO-8859-1">"#)
		expect(script(.charset(.utf8)), #"<script charset="UTF-8"></script>"#)
	}

	@Test func renderMeta() {
		expect(meta(.name("viewport"), .content("width=device-width, initial-scale=1")), #"<meta name="viewport" content="width=device-width, initial-scale=1">"#)
		expect(meta(.httpEquiv("refresh"), .content("5")), #"<meta http-equiv="refresh" content="5">"#)
	}

	// MARK: - Scripting

	@Test func renderScript() {
		expect(script(.async), "<script async></script>")
		expect(script(.defer), "<script defer></script>")
		expect(script(.noModule), "<script nomodule></script>")
		expect(script(.src("/app.js"), .type("module"), .crossOrigin(.anonymous), .async), #"<script src="/app.js" type="module" crossorigin="anonymous" async></script>"#)
	}

	// MARK: - Resources

	@Test func renderIntegrity() {
		expect(link(.integrity("sha384-abc")), #"<link integrity="sha384-abc">"#)
		expect(script(.integrity("sha384-abc")), #"<script integrity="sha384-abc"></script>"#)
	}

	@Test func renderNonce() {
		expect(link(.nonce("r4nd0m")), #"<link nonce="r4nd0m">"#)
		expect(script(.nonce("r4nd0m")), #"<script nonce="r4nd0m"></script>"#)
	}

	@Test func renderResourceType() {
		expect(link(.as(.fetch)), #"<link as="fetch">"#)
		expect(link(.as(.font)), #"<link as="font">"#)
		expect(link(.as(.image)), #"<link as="image">"#)
		expect(link(.as(.script)), #"<link as="script">"#)
		expect(link(.as(.style)), #"<link as="style">"#)
		expect(link(.as(.track)), #"<link as="track">"#)
	}

	@Test func renderResourceExamples() {
		expect(link(.rel(.preload), .href("/inter.woff2"), .as(.font), .crossOrigin), #"<link rel="preload" href="/inter.woff2" as="font" crossorigin>"#)
		expect(script(.src("/app.js"), .integrity("sha384-abc"), .crossOrigin(.anonymous)), #"<script src="/app.js" integrity="sha384-abc" crossorigin="anonymous"></script>"#)
		expect(script(.src("/legacy.js"), .noModule, .nonce("r4nd0m")), #"<script src="/legacy.js" nomodule nonce="r4nd0m"></script>"#)
	}

	// MARK: - Text Level

	@Test func renderCite() {
		expect(blockquote(.cite("https://example.com")) {}, #"<blockquote cite="https://example.com"></blockquote>"#)
		expect(del(.cite("/changes/1")) {}, #"<del cite="/changes/1"></del>"#)
		expect(ins(.cite("/changes/2")) {}, #"<ins cite="/changes/2"></ins>"#)
		expect(q(.cite("https://example.com")) {}, #"<q cite="https://example.com"></q>"#)
	}

	@Test func renderDateTime() {
		expect(del(.dateTime("2026-12-18")) {}, #"<del datetime="2026-12-18"></del>"#)
		expect(ins(.dateTime("2026-12-18")) {}, #"<ins datetime="2026-12-18"></ins>"#)
		expect(time(.dateTime("2026-12-18T09:00")) { "9am" }, #"<time datetime="2026-12-18T09:00">9am</time>"#)
	}

	@Test func renderOrderedList() {
		expect(ol(.reversed) {}, "<ol reversed></ol>")
		expect(ol(.start(5)) {}, #"<ol start="5"></ol>"#)
		expect(ol(.reversed, .start(3)) { li(.value("3")) { "c" } }, #"<ol reversed start="3"><li value="3">c</li></ol>"#)
	}

	@Test func renderOrderedListType() {
		expect(ol(.type(.decimal)) {}, #"<ol type="1"></ol>"#)
		expect(ol(.type(.lowerAlpha)) {}, #"<ol type="a"></ol>"#)
		expect(ol(.type(.upperAlpha)) {}, #"<ol type="A"></ol>"#)
		expect(ol(.type(.lowerRoman)) {}, #"<ol type="i"></ol>"#)
		expect(ol(.type(.upperRoman)) {}, #"<ol type="I"></ol>"#)
	}

	@Test func renderDataValue() {
		expect(data(.value("42")) { "Answer" }, #"<data value="42">Answer</data>"#)
	}

	// MARK: - Interactive

	@Test func renderOpen() {
		expect(details(.open) {}, "<details open></details>")
		expect(dialog(.open) {}, "<dialog open></dialog>")
	}

	@Test func renderClosedBy() {
		expect(dialog(.closedBy(.any)) {}, #"<dialog closedby="any"></dialog>"#)
		expect(dialog(.closedBy(.closeRequest)) {}, #"<dialog closedby="closerequest"></dialog>"#)
		expect(dialog(.closedBy(.none)) {}, #"<dialog closedby="none"></dialog>"#)
	}

	@Test func renderDetails() {
		let test = details(.name("faq"), .open) {
			summary { "Question" }
			p { "Answer" }
		}

		expect(test, #"<details name="faq" open><summary>Question</summary><p>Answer</p></details>"#)
	}
}
