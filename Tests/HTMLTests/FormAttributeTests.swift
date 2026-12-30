//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct FormAttributeTests {

	@Test func renderAcceptCharset() {
		expect(form(.acceptCharset("UTF-8")) {}, #"<form accept-charset="UTF-8"></form>"#)
	}

	@Test func renderAction() {
		expect(form(.action("/login")) {}, #"<form action="/login"></form>"#)
	}

	@Test func renderAutocomplete() {
		expect(form(.autocomplete(true)) {}, #"<form autocomplete="on"></form>"#)
		expect(form(.autocomplete(false)) {}, #"<form autocomplete="off"></form>"#)
	}

	@Test func renderEncType() {
		expect(form(.encType(.application)) {}, #"<form enctype="application/x-www-form-urlencoded"></form>"#)
		expect(form(.encType(.multipart)) {}, #"<form enctype="multipart/form-data"></form>"#)

		#if DEBUG
		expect(form(.encType(.text)) {}, #"<form enctype="text/plain"></form>"#)
		#endif
	}

	@Test func renderMethod() {
		expect(form(.method(.get)) {}, #"<form method="get"></form>"#)
		expect(form(.method(.post)) {}, #"<form method="post"></form>"#)
		expect(form(.method(.dialog)) {}, #"<form method="dialog"></form>"#)
	}

	@Test func renderNoValidate() {
		expect(form(.noValidate) {}, "<form novalidate></form>")
	}

	@Test func renderFormRelationship() {
		expect(form(.rel(.external)) {}, #"<form rel="external"></form>"#)
		expect(form(.rel(.nofollow)) {}, #"<form rel="nofollow"></form>"#)
		expect(form(.rel(.noopener)) {}, #"<form rel="noopener"></form>"#)
		expect(form(.rel(.opener)) {}, #"<form rel="opener"></form>"#)
		expect(form(.rel(.help)) {}, #"<form rel="help"></form>"#)
		expect(form(.rel(.next)) {}, #"<form rel="next"></form>"#)
		expect(form(.rel(.prev)) {}, #"<form rel="prev"></form>"#)
		expect(form(.rel(.search)) {}, #"<form rel="search"></form>"#)
		expect(form(.rel(.license)) {}, #"<form rel="license"></form>"#)
		expect(form(.rel(.noreferrer)) {}, #"<form rel="noreferrer"></form>"#)
	}

	@Test func renderMultipleFormRelationships() {
		expect(form(.rel(.noopener, .noreferrer)) {}, #"<form rel="noopener noreferrer"></form>"#)
		expect(form(.rel([.noreferrer, .external])) {}, #"<form rel="noreferrer external"></form>"#)
	}

	@Test func renderNameAndTarget() {
		expect(form(.name("login"), .target(._self)) {}, #"<form name="login" target="_self"></form>"#)
	}

	@Test func renderLoginForm() {
		let test = form(.action("/login"), .method(.post), .autocomplete(true), .noValidate) {
			input(.name("email"), .type(.email))
			button(.type(.submit)) { "Sign in" }
		}

		expect(test, #"<form action="/login" method="post" autocomplete="on" novalidate><input name="email" type="email"><button type="submit">Sign in</button></form>"#)
	}
}
