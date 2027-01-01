//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML
public import Markup

extension SVG {

	/// A node containing attributes and content.
	public struct Element<Tag: SVG.Tag, Content: SVG.Node>: SVG.Node {

		/// The attributes of the element.
		@usableFromInline let attributes: [Attribute<Tag>]

		/// The children of the element.
		@usableFromInline let content: Content

		/// Creates an element with the given attributes and children.
		///
		/// - Parameters:
		///   - name: The name of the element.
		///   - attributes: The attributes of the element.
		///   - build: The closure that builds the content.
		@inlinable public init(_ attributes: Attribute<Tag>..., @ContentBuilder build: () -> Content) {
			self.attributes = attributes
			self.content = build()
		}

		/// Creates an element with the given attributes and children.
		///
		/// - Parameters:
		///   - name: The name of the element.
		///   - attributes: The attributes of the element.
		///   - build: The closure that builds the content.
		@inlinable public init(_ attributes: Attribute<Tag>?..., @ContentBuilder build: () -> Content) {
			self.attributes = attributes.compactMap { $0 }
			self.content = build()
		}

		/// Renders the element using the given renderer.
		///
		/// - Parameter renderer: A renderer used for rendering.
		@inlinable public consuming func render(using renderer: inout some Renderer) {
			if Content.self == Empty.self {
				renderer.append(start: Tag.self, attributes: attributes, terminator: " /")
			} else {
				renderer.append(start: Tag.self, attributes: attributes, terminator: nil)
				content.render(using: &renderer)
				renderer.append(end: Tag.self)
			}
		}
	}
}

// MARK: -

extension SVG.Element where Content == Empty {

	/// Creates an element with the given attributes.
	///
	/// - Parameters:
	///   - name: The name of the element.
	///   - attributes: The attributes of the element.
	@inlinable public init(_ attributes: Attribute<Tag>?...) {
		self.attributes = attributes.compactMap { $0 }
		self.content = .init()
	}
}

// MARK: -

extension SVG {

	/// A `foreignObject` element. Its content is HTML instead of SVG.
	public struct ForeignElement<Content: HTML.Node>: SVG.Node {

		/// The attributes of the element.
		@usableFromInline let attributes: [Attribute<SVG.ForeignObject>]

		/// The children of the element.
		@usableFromInline let content: Content

		/// Creates an element with the given attributes and children.
		///
		/// - Parameters:
		///   - attributes: The attributes of the element.
		///   - build: The closure that builds the content.
		@inlinable public init(_ attributes: Attribute<SVG.ForeignObject>?..., @ContentBuilder build: () -> Content) {
			self.attributes = attributes.compactMap { $0 }
			self.content = build()
		}

		/// Renders the element using the given renderer.
		///
		/// - Parameter renderer: A renderer used for rendering.
		@inlinable public consuming func render(using renderer: inout some Renderer) {
			if Content.self == Empty.self {
				renderer.append(start: SVG.ForeignObject.self, attributes: attributes, terminator: " /")
			} else {
				renderer.append(start: SVG.ForeignObject.self, attributes: attributes, terminator: nil)
				content.render(using: &renderer)
				renderer.append(end: SVG.ForeignObject.self)
			}
		}
	}
}

// MARK: -

extension SVG.ForeignElement where Content == Empty {

	/// Creates an element with the given attributes.
	///
	/// - Parameter attributes: The attributes of the element.
	@inlinable public init(_ attributes: Attribute<SVG.ForeignObject>?...) {
		self.attributes = attributes.compactMap { $0 }
		self.content = .init()
	}
}
