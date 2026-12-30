//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

@testable import HTMX
import Testing

struct JSONStringLiteralTests {

	@Test(arguments: [
		("",          #""""#),
		("foo",       #""foo""#),
		("/foo/bar",  #""/foo/bar""#),
		("Grüße 👋🏽", #""Grüße 👋🏽""#),
	])
	func `Only adds quotes if nothing needs escaping`(value: String, expected: String) {
		#expect(value.jsonStringLiteral == expected)
	}

	@Test(arguments: [
		(#"a"b"#,    #""a\"b""#),
		(#"a\b"#,    #""a\\b""#),
		("a\nb",     #""a\nb""#),
		("a\rb",     #""a\rb""#),
		("a\tb",     #""a\tb""#),
		("a\r\nb",   #""a\r\nb""#),
		("\u{0}",    #""\u0000""#),
		("\u{1}",    #""\u0001""#),
		("\u{1F}",   #""\u001F""#),
	])
	func `Escapes quotes, backslashes and control characters`(value: String, expected: String) {
		#expect(value.jsonStringLiteral == expected)
	}
}
