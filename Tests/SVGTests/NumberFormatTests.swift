//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

@testable import SVG
import Testing

struct NumberFormatTests {

	@Test(arguments: [
		(1.0,  "1"),
		(1.5,  "1.5"),
		(10.0, "10"),
		(0.0,  "0"),
		(-0.0, "0"),
		(-2.0, "-2"),
		(0.1,  "0.1"),
		(1e20, "1e+20"),
	])
	func `Formats whole numbers without a decimal point`(value: Double, expected: String) {
		#expect(value.formatted == expected)
	}

	@Test func `Renders decimals in every type`() {
		#expect(rect(.x(1.0), .y(1.5), .width(50.0%)).write() == #"<rect x="1" y="1.5" width="50%" />"#)
		#expect(rect(.x(1.0, .cm), .width(12.5%)).write() == #"<rect x="1cm" width="12.5%" />"#)
		#expect(path(.fill(opacity: 1.0)).write() == #"<path fill-opacity="1" />"#)
		#expect(path(.fill(.rgb(255, 0, 0, 1.0))).write() == #"<path fill="rgb(255 0 0 / 1)" />"#)
	}

	@Test func `Leaves integer and string literals unchanged`() {
		#expect(rect(.x(10), .y("1.0"), .width(50%)).write() == #"<rect x="10" y="1.0" width="50%" />"#)
		#expect(path(.fill(opacity: "1.0")).write() == #"<path fill-opacity="1.0" />"#)
		#expect(path(.fill("rgb(255 0 0 / 1.0)")).write() == #"<path fill="rgb(255 0 0 / 1.0)" />"#)
	}
}
