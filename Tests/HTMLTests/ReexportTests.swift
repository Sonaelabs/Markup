//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

/// Uses the re-exported types with `HTML` as the only import of the package.
struct ReexportTests {

	@Test func renderComponentWithNodeContent() {
		let badge = Compound(Badge())

		#expect(render(badge) == "<span>New</span>")
	}

	@Test func renderConditional() {
		let first: Conditional<Text, Empty> = .first(Text("a"))
		let second: Conditional<Text, Empty> = .second(Empty())

		#expect(render(first) == "a")
		#expect(render(second) == "")
	}

	@Test func renderCustomTag() {
		var renderer = NameRenderer()

		renderer.append(start: Custom.self, attributes: [], terminator: nil)
		renderer.append(end: Custom.self)

		#expect(renderer.output == "<custom></custom>")
	}

	// MARK: -

	private func render(_ node: some Node) -> String {
		var renderer = NameRenderer()
		node.render(using: &renderer)
		return renderer.output
	}
}

// MARK: -

private struct Badge: Component {
	var content: some Node { span { "New" } }
}

private enum Custom: TagDefinition {
	static let name: StaticString = "custom"
}

/// A minimal renderer that ignores attributes and terminators.
private struct NameRenderer: Renderer {
	var output = ""

	mutating func append(comment: consuming StaticString) {}
	mutating func append(raw: consuming String) { output += raw }
	mutating func append(text: consuming String) { output += text }

	mutating func append<Tag: TagDefinition>(start tag: Tag.Type, attributes: consuming [Attribute<Tag>], terminator: StaticString?) {
		output += "<\(tag.name)>"
	}

	mutating func append<Tag: TagDefinition>(end tag: Tag.Type) {
		output += "</\(tag.name)>"
	}
}
