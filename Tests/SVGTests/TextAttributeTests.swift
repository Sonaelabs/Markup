//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import SVG
import Testing

struct TextAttributeTests {

	@Test func renderLabel() {
		let label = text(.x(12), .y(12), .textAnchor(.middle), .dominantBaseline(.central)) { "A" }
		#expect(label.write() == #"<text x="12" y="12" text-anchor="middle" dominant-baseline="central">A</text>"#)
	}

	@Test func renderLines() {
		let lines = text(.x(0), .y(20), .textLength(120), .lengthAdjust(.spacingAndGlyphs)) {
			"Total"
			tspan(.x(0), .dy(1.2, .em)) { "42" }
		}
		#expect(lines.write() == #"<text x="0" y="20" textLength="120" lengthAdjust="spacingAndGlyphs">Total<tspan x="0" dy="1.2em">42</tspan></text>"#)
	}

	@Test func renderTextAnchor() {
		#expect(text(.textAnchor(.start)).write() == #"<text text-anchor="start" />"#)
		#expect(text(.textAnchor(.middle)).write() == #"<text text-anchor="middle" />"#)
		#expect(text(.textAnchor(.end)).write() == #"<text text-anchor="end" />"#)
	}

	@Test func renderDominantBaseline() {
		#expect(text(.dominantBaseline(.auto)).write() == #"<text dominant-baseline="auto" />"#)
		#expect(text(.dominantBaseline(.alphabetic)).write() == #"<text dominant-baseline="alphabetic" />"#)
		#expect(text(.dominantBaseline(.ideographic)).write() == #"<text dominant-baseline="ideographic" />"#)
		#expect(text(.dominantBaseline(.middle)).write() == #"<text dominant-baseline="middle" />"#)
		#expect(text(.dominantBaseline(.central)).write() == #"<text dominant-baseline="central" />"#)
		#expect(text(.dominantBaseline(.mathematical)).write() == #"<text dominant-baseline="mathematical" />"#)
		#expect(text(.dominantBaseline(.hanging)).write() == #"<text dominant-baseline="hanging" />"#)
		#expect(text(.dominantBaseline(.textTop)).write() == #"<text dominant-baseline="text-top" />"#)
		#expect(text(.dominantBaseline(.textBottom)).write() == #"<text dominant-baseline="text-bottom" />"#)
	}

	@Test func renderTextLength() {
		#expect(text(.textLength(1.5)).write() == #"<text textLength="1.5" />"#)
		#expect(text(.textLength(1.2, .em)).write() == #"<text textLength="1.2em" />"#)
		#expect(text(.textLength(50%)).write() == #"<text textLength="50%" />"#)
	}

	@Test func renderLengthAdjust() {
		#expect(text(.lengthAdjust(.spacing)).write() == #"<text lengthAdjust="spacing" />"#)
		#expect(text(.lengthAdjust(.spacingAndGlyphs)).write() == #"<text lengthAdjust="spacingAndGlyphs" />"#)
	}

	@Test func renderOffset() {
		#expect(text(.dx(1.5)).write() == #"<text dx="1.5" />"#)
		#expect(text(.dx(1.2, .em)).write() == #"<text dx="1.2em" />"#)
		#expect(text(.dx(50%)).write() == #"<text dx="50%" />"#)
		#expect(text(.dy(1.5)).write() == #"<text dy="1.5" />"#)
		#expect(text(.dy(1.2, .em)).write() == #"<text dy="1.2em" />"#)
		#expect(text(.dy(50%)).write() == #"<text dy="50%" />"#)
		#expect(text(.dx(-2), .dy(-0.5, .em)).write() == #"<text dx="-2" dy="-0.5em" />"#)
	}

	@Test func renderOnEveryElement() {
		#expect(text(.textAnchor(.end), .dominantBaseline(.hanging), .textLength(10), .lengthAdjust(.spacing)).write() == #"<text text-anchor="end" dominant-baseline="hanging" textLength="10" lengthAdjust="spacing" />"#)
		#expect(textPath(.textAnchor(.end), .dominantBaseline(.hanging), .textLength(10), .lengthAdjust(.spacing)).write() == #"<textPath text-anchor="end" dominant-baseline="hanging" textLength="10" lengthAdjust="spacing" />"#)
		#expect(tspan(.textAnchor(.end), .dominantBaseline(.hanging), .textLength(10), .lengthAdjust(.spacing)).write() == #"<tspan text-anchor="end" dominant-baseline="hanging" textLength="10" lengthAdjust="spacing" />"#)
		#expect(tspan(.dx(1), .dy(2)).write() == #"<tspan dx="1" dy="2" />"#)
	}
}
