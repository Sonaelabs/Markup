//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

@testable import HTMX
import Testing

struct ModifierValueTests {

	@Test(arguments: ["", "window", "#foo", "[name='foo']", #"[name="foo"]"#, #"[a='1'][b="2"]"#])
	func `Leaves values without whitespace or comma bare`(value: String) {
		#expect(value.quotedModifierValue == value)
	}

	@Test(arguments: [
		("closest .foo",       "'closest .foo'"),
		("closest\t.foo",      "'closest\t.foo'"),
		("closest\n.foo",      "'closest\n.foo'"),
		(".foo,.bar",          "'.foo,.bar'"),
		(#"find [a="1"]"#,     #"'find [a="1"]'"#),
		(#"[a="1"],[b="2"]"#,  #"'[a="1"],[b="2"]'"#),
	])
	func `Wraps values with whitespace or comma in single quotes`(value: String, expected: String) {
		#expect(value.quotedModifierValue == expected)
	}

	@Test(arguments: [
		("find [a='1']",    #""find [a='1']""#),
		("[a='1'],[b='2']", #""[a='1'],[b='2']""#),
	])
	func `Wraps values that contain a single quote in double quotes`(value: String, expected: String) {
		#expect(value.quotedModifierValue == expected)
	}

	@Test(arguments: [
		(#"closest a[x='1'] b[y="2"]"#, #"<closest a[x='1'] b[y="2"]/>"#),
		(#"a[x='1'],b[y="2"]"#,         #"<a[x='1'],b[y="2"]/>"#),
	])
	func `Wraps values that contain both quote types in angle brackets`(value: String, expected: String) {
		#expect(value.quotedModifierValue == expected)
	}
}
