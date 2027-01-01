//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import SVG
import Testing

struct FilterAttributeTests {

	@Test func renderShadow() {
		let shadow = filter(.id("shadow"), .x(-20%), .y(-20%), .width(140%), .height(140%)) {
			feDropShadow(.dx(0), .dy(2), .stdDeviation(3), .flood(color: "#000"), .flood(opacity: 0.25))
		}
		#expect(shadow.write() == ##"<filter id="shadow" x="-20%" y="-20%" width="140%" height="140%"><feDropShadow dx="0" dy="2" stdDeviation="3" flood-color="#000" flood-opacity="0.25" /></filter>"##)
	}

	@Test func renderGlow() {
		let glow = filter(.id("glow")) {
			feGaussianBlur(.in(.sourceAlpha), .stdDeviation(4, 0), .result("blur"))
			feFlood(.flood(color: .currentColor), .result("color"))
			feComposite(.in("color"), .in2("blur"), .operator(.in), .result("glow"))
			feMerge {
				feMergeNode(.in("glow"))
				feMergeNode(.in(.sourceGraphic))
			}
		}
		#expect(glow.write() == #"<filter id="glow"><feGaussianBlur in="SourceAlpha" stdDeviation="4 0" result="blur" /><feFlood flood-color="currentColor" result="color" /><feComposite in="color" in2="blur" operator="in" result="glow" /><feMerge><feMergeNode in="glow" /><feMergeNode in="SourceGraphic" /></feMerge></filter>"#)
	}

	@Test func renderGray() {
		let gray = filter(.id("gray")) {
			feColorMatrix(.type(.saturate), .values(0), .result("gray"))
			feBlend(.in(.sourceGraphic), .in2("gray"), .mode(.multiply))
		}
		#expect(gray.write() == #"<filter id="gray"><feColorMatrix type="saturate" values="0" result="gray" /><feBlend in="SourceGraphic" in2="gray" mode="multiply" /></filter>"#)
	}

	@Test func renderInputOnEveryElement() {
		#expect(feBlend(.in("blur")).write() == #"<feBlend in="blur" />"#)
		#expect(feColorMatrix(.in("blur")).write() == #"<feColorMatrix in="blur" />"#)
		#expect(feComposite(.in("blur")).write() == #"<feComposite in="blur" />"#)
		#expect(feDropShadow(.in("blur")).write() == #"<feDropShadow in="blur" />"#)
		#expect(feGaussianBlur(.in("blur")).write() == #"<feGaussianBlur in="blur" />"#)
		#expect(feMergeNode(.in("blur")).write() == #"<feMergeNode in="blur" />"#)
		#expect(feOffset(.in("blur")).write() == #"<feOffset in="blur" />"#)
		#expect(feBlend(.in2(.sourceAlpha)).write() == #"<feBlend in2="SourceAlpha" />"#)
		#expect(feComposite(.in2(.sourceAlpha)).write() == #"<feComposite in2="SourceAlpha" />"#)
	}

	@Test func renderInputWithVariable() {
		let name = "blur"
		#expect(feOffset(.in(.result(name))).write() == #"<feOffset in="blur" />"#)
	}

	@Test func renderResultOnEveryElement() {
		#expect(feBlend(.result("step")).write() == #"<feBlend result="step" />"#)
		#expect(feColorMatrix(.result("step")).write() == #"<feColorMatrix result="step" />"#)
		#expect(feComposite(.result("step")).write() == #"<feComposite result="step" />"#)
		#expect(feDropShadow(.result("step")).write() == #"<feDropShadow result="step" />"#)
		#expect(feFlood(.result("step")).write() == #"<feFlood result="step" />"#)
		#expect(feGaussianBlur(.result("step")).write() == #"<feGaussianBlur result="step" />"#)
		#expect(feMerge(.result("step")).write() == #"<feMerge result="step" />"#)
		#expect(feOffset(.result("step")).write() == #"<feOffset result="step" />"#)
	}

	@Test func renderBlur() {
		#expect(feGaussianBlur(.stdDeviation(1.5)).write() == #"<feGaussianBlur stdDeviation="1.5" />"#)
		#expect(feGaussianBlur(.stdDeviation(4, 0.5)).write() == #"<feGaussianBlur stdDeviation="4 0.5" />"#)
		#expect(feDropShadow(.stdDeviation(1.5)).write() == #"<feDropShadow stdDeviation="1.5" />"#)
		#expect(feDropShadow(.stdDeviation(4, 0.5)).write() == #"<feDropShadow stdDeviation="4 0.5" />"#)
	}

	@Test func renderOffset() {
		#expect(feOffset(.dx(-1), .dy(2.5)).write() == #"<feOffset dx="-1" dy="2.5" />"#)
		#expect(feDropShadow(.dx(-1), .dy(2.5)).write() == #"<feDropShadow dx="-1" dy="2.5" />"#)
	}

	@Test func renderFlood() {
		#expect(feFlood(.flood(color: .rgb(255, 0, 0)), .flood(opacity: "50%")).write() == #"<feFlood flood-color="rgb(255 0 0)" flood-opacity="50%" />"#)
		#expect(feDropShadow(.flood(color: .rgb(255, 0, 0)), .flood(opacity: "50%")).write() == #"<feDropShadow flood-color="rgb(255 0 0)" flood-opacity="50%" />"#)
	}

	@Test func renderBlendMode() {
		#expect(feBlend(.mode(.normal)).write() == #"<feBlend mode="normal" />"#)
		#expect(feBlend(.mode(.multiply)).write() == #"<feBlend mode="multiply" />"#)
		#expect(feBlend(.mode(.screen)).write() == #"<feBlend mode="screen" />"#)
		#expect(feBlend(.mode(.overlay)).write() == #"<feBlend mode="overlay" />"#)
		#expect(feBlend(.mode(.darken)).write() == #"<feBlend mode="darken" />"#)
		#expect(feBlend(.mode(.lighten)).write() == #"<feBlend mode="lighten" />"#)
		#expect(feBlend(.mode(.colorDodge)).write() == #"<feBlend mode="color-dodge" />"#)
		#expect(feBlend(.mode(.colorBurn)).write() == #"<feBlend mode="color-burn" />"#)
		#expect(feBlend(.mode(.hardLight)).write() == #"<feBlend mode="hard-light" />"#)
		#expect(feBlend(.mode(.softLight)).write() == #"<feBlend mode="soft-light" />"#)
		#expect(feBlend(.mode(.difference)).write() == #"<feBlend mode="difference" />"#)
		#expect(feBlend(.mode(.exclusion)).write() == #"<feBlend mode="exclusion" />"#)
		#expect(feBlend(.mode(.hue)).write() == #"<feBlend mode="hue" />"#)
		#expect(feBlend(.mode(.saturation)).write() == #"<feBlend mode="saturation" />"#)
		#expect(feBlend(.mode(.color)).write() == #"<feBlend mode="color" />"#)
		#expect(feBlend(.mode(.luminosity)).write() == #"<feBlend mode="luminosity" />"#)
	}

	@Test func renderCompositeOperator() {
		#expect(feComposite(.operator(.over)).write() == #"<feComposite operator="over" />"#)
		#expect(feComposite(.operator(.in)).write() == #"<feComposite operator="in" />"#)
		#expect(feComposite(.operator(.out)).write() == #"<feComposite operator="out" />"#)
		#expect(feComposite(.operator(.atop)).write() == #"<feComposite operator="atop" />"#)
		#expect(feComposite(.operator(.xor)).write() == #"<feComposite operator="xor" />"#)
		#expect(feComposite(.operator(.lighter)).write() == #"<feComposite operator="lighter" />"#)
	}

	@Test func renderColorMatrix() {
		#expect(feColorMatrix(.type(.matrix), .values(1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0.5, 0)).write() == #"<feColorMatrix type="matrix" values="1 0 0 0 0 0 1 0 0 0 0 0 1 0 0 0 0 0 0.5 0" />"#)
		#expect(feColorMatrix(.type(.saturate), .values(0.5)).write() == #"<feColorMatrix type="saturate" values="0.5" />"#)
		#expect(feColorMatrix(.type(.hueRotate), .values(-90)).write() == #"<feColorMatrix type="hueRotate" values="-90" />"#)
		#expect(feColorMatrix(.type(.luminanceToAlpha)).write() == #"<feColorMatrix type="luminanceToAlpha" />"#)
	}

	@Test func renderNegativePercentage() {
		#expect(rect(.x(-20%), .y(-12.5%)).write() == #"<rect x="-20%" y="-12.5%" />"#)
		let inset = 10.0
		let outset = -10.0
		#expect(rect(.x(-inset%), .y(-outset%)).write() == #"<rect x="-10%" y="10%" />"#)
	}
}
