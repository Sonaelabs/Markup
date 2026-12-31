//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import SVG
import Testing

/// Uses the elements that exist in HTML and SVG with both targets imported.
struct SharedElementTests {

	@Test func renderLink() {
		let link = a(.href("https://example.com")) { "Link" }

		#expect(link.write() == #"<a href="https://example.com">Link</a>"#)
	}

	@Test func renderLinkInHTML() {
		let paragraph = p {
			a(.href("/rooms"), .target(._blank)) { span { "Rooms" } }
		}

		#expect(paragraph.write() == #"<p><a href="/rooms" target="_blank"><span>Rooms</span></a></p>"#)
	}

	@Test func renderLinkInSVG() {
		let icon = svg {
			a(.href("/rooms"), .opacity(0.5), .transform(.scale(2))) { circle(.r(1)) }
		}

		#expect(icon.write() == #"<svg><a href="/rooms" opacity="0.5" transform="scale(2)"><circle r="1" /></a></svg>"#)
	}

	@Test func renderTitleInHTML() {
		let document = head { title { "Rooms" } }

		#expect(document.write() == "<head><title>Rooms</title></head>")
	}

	@Test func renderTitleInSVG() {
		let icon = svg {
			title { "Rooms" }
			g { title { "Kitchen" } }
		}

		#expect(icon.write() == "<svg><title>Rooms</title><g><title>Kitchen</title></g></svg>")
	}

	@Test func renderBothInOneDocument() {
		let document = html {
			head { title { "Rooms" } }
			body {
				a(.href("/")) {
					svg {
						title { "Home" }
						a(.href("#icon")) { path(.d("M0 0Z")) }
					}
				}
			}
		}

		#expect(document.write() == ##"<html><head><title>Rooms</title></head><body><a href="/"><svg><title>Home</title><a href="#icon"><path d="M0 0Z" /></a></svg></a></body></html>"##)
	}

	@Test func renderWithoutContent() {
		#expect(svg { a(.href("#icon")) }.write() == ##"<svg><a href="#icon"></a></svg>"##)
		#expect(svg { title {} }.write() == "<svg><title></title></svg>")
	}

	@Test func conformDependingOnContent() {
		let text: any Node = a { "Link" }
		#expect(text is any HTML.Node)
		#expect(text is any SVG.Node)

		let html: any Node = a { span { "Link" } }
		#expect(html is any HTML.Node)
		#expect(!(html is any SVG.Node))

		let svg: any Node = a { circle(.r(1)) }
		#expect(!(svg is any HTML.Node))
		#expect(svg is any SVG.Node)

		let paragraph: any Node = p { "Text" }
		#expect(!(paragraph is any SVG.Node))
	}
}
