//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

@testable import Markup

/// A test-only element with attributes and content.
struct TestElement<Tag: TagDefinition, Content: Node>: Node {

	let attributes: [Attribute<Tag>]
	let content: Content

	/// Creates an element, dropping attributes that are `nil`.
	init(_ attributes: Attribute<Tag>?..., @ContentBuilder build: () -> Content) {
		self.attributes = attributes.compactMap { $0 }
		self.content = build()
	}

	consuming func render(using renderer: inout some Renderer) {
		renderer.append(start: Tag.self, attributes: attributes, terminator: nil)
		content.render(using: &renderer)
		renderer.append(end: Tag.self)
	}
}

// MARK: -

/// A test-only element with attributes and an optional terminator, but no content or end tag.
struct TestVoidElement<Tag: TagDefinition>: Node {

	let attributes: [Attribute<Tag>]
	let terminator: StaticString?

	/// Creates a void element, dropping attributes that are `nil`.
	init(_ attributes: Attribute<Tag>?..., terminator: StaticString? = nil) {
		self.attributes = attributes.compactMap { $0 }
		self.terminator = terminator
	}

	consuming func render(using renderer: inout some Renderer) {
		renderer.append(start: Tag.self, attributes: attributes, terminator: terminator)
	}
}

// MARK: -

typealias foo<Content: Node> = TestElement<Tags.foo, Content>
typealias bar<Content: Node> = TestElement<Tags.bar, Content>
typealias baz = TestVoidElement<Tags.baz>
