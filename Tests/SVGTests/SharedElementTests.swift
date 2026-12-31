//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import SVG
import Testing

/// Uses `a` and `title` with both `HTML` and `SVG` imported.
struct SharedElementTests {

	@Test func renderLinkInHTML() {
		let node = div { a(.href("/x")) { "Link" } }
		#expect(node.write() == #"<div><a href="/x">Link</a></div>"#)
	}

	@Test func renderLinkInSVG() {
		let node = svg { a(.href("/x"), .opacity(0.5)) { path(.d("M0 0")) } }
		#expect(node.write() == #"<svg><a href="/x" opacity="0.5"><path d="M0 0" /></a></svg>"#)
	}

	@Test func renderTitleInHTML() {
		let node = head { title { "Home" } }
		#expect(node.write() == "<head><title>Home</title></head>")
	}

	@Test func renderTitleInSVG() {
		let node = svg { title { "Logo" }; path() }
		#expect(node.write() == "<svg><title>Logo</title><path /></svg>")
	}

	@Test func renderLinkAroundImage() {
		let node = div { a(.href("/")) { svg { title { "Logo" } }; span { "Home" } } }
		#expect(node.write() == #"<div><a href="/"><svg><title>Logo</title></svg><span>Home</span></a></div>"#)
	}

	@Test func renderLinksInForEach() {
		let list = nav { ForEach(1...2) { index in a(.href("/\(index)")) { "\(index)" } } }
		#expect(list.write() == #"<nav><a href="/1">1</a><a href="/2">2</a></nav>"#)

		let chart = svg { ForEach(1...2) { index in a(.href("/\(index)")) { circle(.r(1)) } } }
		#expect(chart.write() == #"<svg><a href="/1"><circle r="1" /></a><a href="/2"><circle r="1" /></a></svg>"#)
	}

	@Test(arguments: [true, false]) func renderConditions(isLinked: Bool) {
		let text = div {
			if isLinked { a(.href("/x")) { "Link" } } else { span { "Text" } }
			if isLinked { a { "More" } }
		}
		#expect(text.write() == (isLinked ? #"<div><a href="/x">Link</a><a>More</a></div>"# : "<div><span>Text</span></div>"))

		let image = svg {
			if isLinked { a(.href("/x")) { path() } } else { path() }
			if isLinked { title { "Link" } }
		}
		#expect(image.write() == (isLinked ? #"<svg><a href="/x"><path /></a><title>Link</title></svg>"# : "<svg><path /></svg>"))
	}

	@Test func tagsAreShared() {
		#expect(SVG.A.self == HTML.A.self)
		#expect(SVG.Title.self == HTML.Title.self)
	}

	@Test func renderComponents() {
		let node = div { TextLink().content; svg { ShapeLink().content } }
		#expect(node.write() == #"<div><a href="/x">Link</a><svg><a href="/x"><path /></a></svg></div>"#)
	}
}

// MARK: -

private struct TextLink: Component {
	var content: some HTML.Node { a(.href("/x")) { "Link" } }
}

private struct ShapeLink: Component {
	var content: some SVG.Node { a(.href("/x")) { path() } }
}
