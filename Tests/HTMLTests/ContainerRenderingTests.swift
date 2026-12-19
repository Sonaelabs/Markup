//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Markup
import Testing

struct ContainerRenderingTests {

	@Test func renderStringLiteralAsEscapedText() {
		expect(p { "a < b & c" }, "<p>a &lt; b &amp; c</p>")
	}

	@Test func renderPrimitivesAsChildren() {
		let test = div {
			Text("<t>")
			Raw("<b>r</b>")
			Comment("c")
		}

		expect(test, "<div>&lt;t&gt;<b>r</b><!-- c --></div>")
	}

	@Test func renderEmptyAsChild() {
		expect(div { Empty() }, "<div></div>")
	}

	@Test func renderForEach() {
		let items = ["a", "b", "c"]

		let test = ul {
			ForEach(items) { item in
				li { item }
			}
		}

		expect(test, "<ul><li>a</li><li>b</li><li>c</li></ul>")
	}

	@Test func renderEmptyForEach() {
		let items = [String]()

		let test = ul {
			ForEach(items) { item in
				li { item }
			}
		}

		expect(test, "<ul></ul>")
	}

	@Test func renderForEachDirectly() {
		let test = ForEach(["a", "b"]) { item in
			li { item }
		}

		expect(test, "<li>a</li><li>b</li>")
	}

	@Test func renderArrayAsChild() {
		let items = [li { "a" }, li { "b" }]

		expect(ul { items }, "<ul><li>a</li><li>b</li></ul>")
	}

	@Test func renderOptionalAsChild() {
		let present: Text? = Text("present")
		let missing: Text? = nil

		expect(div { present }, "<div>present</div>")
		expect(div { missing }, "<div></div>")
	}

	// MARK: - Components

	@Test func renderComponent() {
		expect(div { Greeting(name: "Felix") }, "<div><p>Hello, Felix</p></div>")
	}

	@Test func renderComponentDirectly() {
		expect(Compound(Greeting(name: "<Felix>")), "<p>Hello, &lt;Felix&gt;</p>")
	}

	@Test func renderContainerComponent() {
		let test = Card {
			h2 { "Title" }
			Greeting(name: "Felix")
		}

		expect(Compound(test), #"<article class="card"><h2>Title</h2><p>Hello, Felix</p></article>"#)
	}

	@Test func renderNestedContainerComponents() {
		let test = Card {
			Card {
				"inner"
			}
		}

		expect(Compound(test), #"<article class="card"><article class="card">inner</article></article>"#)
	}
}

// MARK: -

private struct Greeting: Component {
	let name: String

	var content: some HTML.Node {
		p {
			"Hello, "
			name
		}
	}
}

private struct Card<Children: HTML.Node>: Component {
	let children: Children

	init(@ContentBuilder children: () -> Children) {
		self.children = children()
	}

	var content: some HTML.Node {
		article(.class("card")) {
			children
		}
	}
}
