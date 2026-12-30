//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
import SVG

struct AttributeRenderingTests {

	@Test func renderRectAttributes() {
		#expect(rect(.x(1), .y(2), .width(3), .height(4)).draw() == #"<rect x="1" y="2" width="3" height="4" />"#)
		#expect(rect(.x(1), .y(2), .width(30%), .height(4, .cm)).draw() == #"<rect x="1" y="2" width="30%" height="4cm" />"#)
	}

	@Test func renderFillRule() {
		#expect(path(.fill(rule: .nonzero)).draw() == #"<path fill-rule="nonzero" />"#)
		#expect(path(.fill(rule: .evenodd)).draw() == #"<path fill-rule="evenodd" />"#)
	}

	@Test func renderMiterClipLineJoin() {
		#expect(path(.stroke(lineJoin: .miterClip)).draw() == #"<path stroke-linejoin="miter-clip" />"#)
	}

	@Test func renderPaintWithPercentageAlpha() {
		#expect(path(.fill(.rgb(255, 0, 0, 50%))).draw() == #"<path fill="rgb(255 0 0 / 50%)" />"#)
	}
}
