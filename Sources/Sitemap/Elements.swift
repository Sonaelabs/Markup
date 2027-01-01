//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

extension Sitemap {

	/// A node containing attributes and content.
	public struct Element<Tag: Sitemap.Tag, Content: Sitemap.Node>: Sitemap.Node {

		/// The attributes of the element.
		@usableFromInline let attributes: [Attribute<Tag>]

		/// The children of the element.
		@usableFromInline let content: Content

		/// Creates an element with the given attributes and children.
		///
		/// - Parameters:
		///   - attributes: The attributes of the element.
		///   - build: The closure that builds the content.
		@inlinable public init(_ attributes: Attribute<Tag>..., @ContentBuilder build: () -> Content) {
			self.attributes = attributes
			self.content = build()
		}

		/// Creates an element with the given attributes and children.
		///
		/// - Parameters:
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

extension Sitemap.Element where Content == Empty {

	/// Creates an element with the given attributes.
	///
	/// - Parameters:
	///   - attributes: The attributes of the element.
	@inlinable public init(_ attributes: Attribute<Tag>?...) {
		self.attributes = attributes.compactMap { $0 }
		self.content = .init()
	}
}

// MARK: -

extension Sitemap {

	/// A node containing only attributes between `<?` and `?>`.
	public struct Declaration<Tag: Sitemap.Tag>: Sitemap.Node {

		/// The attributes of the declaration.
		@usableFromInline let attributes: [Attribute<Tag>]

		/// Creates a declaration with the given attributes.
		///
		/// - Parameter attributes: The attributes of the declaration.
		@inlinable public init(_ attributes: Attribute<Tag>...) {
			self.attributes = attributes
		}

		/// Renders the declaration using the given renderer.
		///
		/// - Parameter renderer: A renderer used for rendering.
		@inlinable public consuming func render(using renderer: inout some Renderer) {
			renderer.append(start: Tag.self, attributes: attributes, terminator: "?")
		}
	}
}
