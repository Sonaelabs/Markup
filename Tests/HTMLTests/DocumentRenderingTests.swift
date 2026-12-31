//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct DocumentRenderingTests {

	@Test(arguments: [true, false])
	func renderDocument(signedIn: Bool) {
		let items = [
			NavigationItem(href: "/bookings", title: "Bookings", current: true),
			NavigationItem(href: "/rooms?view=week&sort=asc", title: "Rooms & Studios", current: false),
		]

		let test = html(.lang("en")) {
			head {
				meta(.charset(.utf8))
				meta(.name("viewport"), .content("width=device-width, initial-scale=1"))
				title { "Sonae & Co" }
				link(.rel(.stylesheet), .href("/styles.css"))
				script(.src("/app.js"), .defer)
			}
			body {
				header {
					Navigation(items: items)
				}
				main {
					if signedIn {
						p { "Welcome back" }
					} else {
						form(.action("/login"), .method(.post)) {
							label(.for("email")) { "Email" }
							input(.id("email"), .name("email"), .type(.email), .autocomplete("email"), .required)
							button(.type(.submit)) { "Sign in" }
						}
					}
				}
				footer {
					p { Raw("&copy; 2026") }
				}
			}
		}

		let mainHTML = signedIn
			? "<main><p>Welcome back</p></main>"
			: #"<main><form action="/login" method="post"><label for="email">Email</label><input id="email" name="email" type="email" autocomplete="email" required><button type="submit">Sign in</button></form></main>"#

		let expected = [
			#"<html lang="en">"#,
			#"<head>"#,
			#"<meta charset="UTF-8">"#,
			#"<meta name="viewport" content="width=device-width, initial-scale=1">"#,
			#"<title>Sonae &amp; Co</title>"#,
			#"<link rel="stylesheet" href="/styles.css">"#,
			#"<script src="/app.js" defer></script>"#,
			#"</head>"#,
			#"<body>"#,
			#"<header>"#,
			#"<nav aria-label="Main"><ul>"#,
			#"<li><a href="/bookings" aria-current="page">Bookings</a></li>"#,
			#"<li><a href="/rooms?view=week&amp;sort=asc">Rooms &amp; Studios</a></li>"#,
			#"</ul></nav>"#,
			#"</header>"#,
			mainHTML,
			#"<footer><p>&copy; 2026</p></footer>"#,
			#"</body>"#,
			#"</html>"#,
		].joined()

		expect(test, expected)
	}

	@Test func renderDocumentWithDoctype() {
		let test = Page().content

		expect(test, #"<!DOCTYPE html><html lang="en"><body>Hello</body></html>"#)
	}
}

// MARK: -

private struct Page: Component {
	var content: some HTML.Node {
		Doctype()
		html(.lang("en")) {
			body { "Hello" }
		}
	}
}

// MARK: -

private struct NavigationItem: Sendable {
	let href: String
	let title: String
	let current: Bool
}

private struct Navigation: Component {
	let items: [NavigationItem]

	var content: some HTML.Node {
		nav(.aria.label("Main")) {
			ul {
				ForEach(items) { item in
					li {
						a(.href(item.href), .aria.current(item.current ? .page : nil)) {
							item.title
						}
					}
				}
			}
		}
	}
}
