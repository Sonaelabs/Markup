//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import SVG
import Testing

struct AnimationAttributeTests {

	@Test func renderAnimate() {
		let pulse = circle(.cx(12), .cy(12), .r(4)) {
			animate(.attributeName("r"), .from(4), .to(10), .dur(.seconds(1)), .repeatCount(.indefinite))
			animate(.attributeName("opacity"), .values(1, 0.2, 1), .dur(.milliseconds(1500)), .begin(.milliseconds(250)), .repeatCount(3))
		}
		#expect(pulse.write() == #"<circle cx="12" cy="12" r="4"><animate attributeName="r" from="4" to="10" dur="1s" repeatCount="indefinite" /><animate attributeName="opacity" values="1;0.2;1" dur="1500ms" begin="250ms" repeatCount="3" /></circle>"#)
	}

	@Test func renderAnimateTransform() {
		let spinner = path(.d("M12 2v4")) {
			animateTransform(.attributeName("transform"), .type(.rotate), .from("0 12 12"), .to("360 12 12"), .dur(.seconds(1)), .repeatCount(.indefinite))
		}
		#expect(spinner.write() == #"<path d="M12 2v4"><animateTransform attributeName="transform" type="rotate" from="0 12 12" to="360 12 12" dur="1s" repeatCount="indefinite" /></path>"#)
	}

	@Test func renderSet() {
		let bar = rect(.width(0), .height(4)) {
			animate(.id("grow"), .attributeName("width"), .to(100%), .dur(.seconds(2)), .begin("click"), .fill(.freeze))
			`set`(.attributeName("fill"), .to("green"), .begin("grow.end"))
		}
		#expect(bar.write() == #"<rect width="0" height="4"><animate id="grow" attributeName="width" to="100%" dur="2s" begin="click" fill="freeze" /><set attributeName="fill" to="green" begin="grow.end" /></rect>"#)
	}

	@Test func renderAnimateMotion() {
		let motion = animateMotion(.dur(.seconds(3)), .repeatCount(.indefinite)) { mpath(.href("#track")) }
		#expect(motion.write() == ##"<animateMotion dur="3s" repeatCount="indefinite"><mpath href="#track" /></animateMotion>"##)
	}

	@Test func renderValues() {
		#expect(animate(.from(-4), .to(0.5)).write() == #"<animate from="-4" to="0.5" />"#)
		#expect(animate(.from(0%), .to(12.5%)).write() == #"<animate from="0%" to="12.5%" />"#)
		#expect(animate(.values("red", "green")).write() == #"<animate values="red;green" />"#)
		#expect(animate(.values(0%, 100%)).write() == #"<animate values="0%;100%" />"#)
		#expect(animateTransform(.values("0 12 12", "360 12 12")).write() == #"<animateTransform values="0 12 12;360 12 12" />"#)
	}

	@Test func renderBegin() {
		#expect(animate(.begin(.zero)).write() == #"<animate begin="0s" />"#)
		#expect(animate(.begin(.seconds(-1))).write() == #"<animate begin="-1s" />"#)
		#expect(animate(.begin(.indefinite)).write() == #"<animate begin="indefinite" />"#)
		#expect(animate(.begin("click")).write() == #"<animate begin="click" />"#)
	}

	@Test func renderRepeatCount() {
		#expect(animate(.repeatCount(2)).write() == #"<animate repeatCount="2" />"#)
		#expect(animate(.repeatCount(1.5)).write() == #"<animate repeatCount="1.5" />"#)
		#expect(animate(.repeatCount(.indefinite)).write() == #"<animate repeatCount="indefinite" />"#)
	}

	@Test func renderFill() {
		#expect(animate(.fill(.freeze)).write() == #"<animate fill="freeze" />"#)
		#expect(animate(.fill(.remove)).write() == #"<animate fill="remove" />"#)
	}

	@Test func renderTransformType() {
		#expect(animateTransform(.type(.translate)).write() == #"<animateTransform type="translate" />"#)
		#expect(animateTransform(.type(.scale)).write() == #"<animateTransform type="scale" />"#)
		#expect(animateTransform(.type(.rotate)).write() == #"<animateTransform type="rotate" />"#)
		#expect(animateTransform(.type(.skewX)).write() == #"<animateTransform type="skewX" />"#)
		#expect(animateTransform(.type(.skewY)).write() == #"<animateTransform type="skewY" />"#)
	}

	@Test func renderOnEveryElement() {
		#expect(animate(.to(1), .dur(.seconds(2)), .begin(.seconds(1)), .repeatCount(3), .fill(.freeze)).write() == #"<animate to="1" dur="2s" begin="1s" repeatCount="3" fill="freeze" />"#)
		#expect(animateMotion(.to(1), .dur(.seconds(2)), .begin(.seconds(1)), .repeatCount(3), .fill(.freeze)).write() == #"<animateMotion to="1" dur="2s" begin="1s" repeatCount="3" fill="freeze" />"#)
		#expect(animateTransform(.to(1), .dur(.seconds(2)), .begin(.seconds(1)), .repeatCount(3), .fill(.freeze)).write() == #"<animateTransform to="1" dur="2s" begin="1s" repeatCount="3" fill="freeze" />"#)
		#expect(`set`(.to(1), .dur(.seconds(2)), .begin(.seconds(1)), .repeatCount(3), .fill(.freeze)).write() == #"<set to="1" dur="2s" begin="1s" repeatCount="3" fill="freeze" />"#)
		#expect(animate(.attributeName("x")).write() == #"<animate attributeName="x" />"#)
		#expect(animateTransform(.attributeName("x")).write() == #"<animateTransform attributeName="x" />"#)
		#expect(`set`(.attributeName("x")).write() == #"<set attributeName="x" />"#)
		#expect(animate(.from(0), .values(0, 1)).write() == #"<animate from="0" values="0;1" />"#)
		#expect(animateMotion(.from(0), .values(0, 1)).write() == #"<animateMotion from="0" values="0;1" />"#)
		#expect(animateTransform(.from(0), .values(0, 1)).write() == #"<animateTransform from="0" values="0;1" />"#)
	}
}
