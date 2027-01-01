//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import SVG
import Testing

struct ForeignObjectTests {

	@Test func renderContent() {
		let node = foreignObject(.x(10), .y(10), .width(180), .height(80)) {
			p { "Text that wraps" }
		}
		#expect(node.write() == #"<foreignObject x="10" y="10" width="180" height="80"><p>Text that wraps</p></foreignObject>"#)
	}

	@Test func renderInHTML() {
		let node = div {
			svg(.viewBox(0, 0, 200, 100)) {
				rect(.width(200), .height(100))
				foreignObject(.width(100%), .height(100%)) {
					p { "A" }
					svg { path() }
				}
			}
		}
		#expect(node.write() == #"<div><svg viewBox="0 0 200 100"><rect width="200" height="100" /><foreignObject width="100%" height="100%"><p>A</p><svg><path /></svg></foreignObject></svg></div>"#)
	}

	@Test func renderWithoutContent() {
		#expect(foreignObject().write() == "<foreignObject />")
		#expect(foreignObject {}.write() == "<foreignObject />")
		#expect(foreignObject(.width(1), .height(2)).write() == #"<foreignObject width="1" height="2" />"#)
	}

	@Test func renderAttributes() {
		#expect(foreignObject(.x(1, .cm), .y(20%)).write() == #"<foreignObject x="1cm" y="20%" />"#)
		#expect(foreignObject(.opacity(0.5)).write() == #"<foreignObject opacity="0.5" />"#)
		#expect(foreignObject(.transform(.scale(2))).write() == #"<foreignObject transform="scale(2)" />"#)
		#expect(foreignObject(.clipPath("frame"), .mask("fade"), .filter("blur")).write() == #"<foreignObject clip-path="url(#frame)" mask="url(#fade)" filter="url(#blur)" />"#)
		#expect(foreignObject(.id("note"), .class("label")).write() == #"<foreignObject id="note" class="label" />"#)
	}

	@Test(arguments: [true, false]) func renderOptionalAttribute(isVisible: Bool) {
		let node = foreignObject(.opacity(0.0).when(!isVisible)) { "A" }
		#expect(node.write() == (isVisible ? "<foreignObject>A</foreignObject>" : #"<foreignObject opacity="0">A</foreignObject>"#))
	}
}
