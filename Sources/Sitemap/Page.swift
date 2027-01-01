//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

extension Sitemap {

	/// A page in a sitemap.
	public struct Page: Node {

		@usableFromInline enum Tag: TagDefinition {
			@usableFromInline static var name: StaticString { "url" }
		}

		@usableFromInline enum Location: TagDefinition {
			@usableFromInline static var name: StaticString { "loc" }
		}

		/// The full address of the page.
		@usableFromInline let address: String

		/// Creates a page with the given address.
		///
		/// - Parameter address: The full address, e.g. `https://example.com/en/`.
		@inlinable public init(_ address: consuming String) {
			self.address = address
		}

		/// Renders the page using the given renderer.
		///
		/// - Parameter renderer: A renderer used for rendering.
		@inlinable public consuming func render(using renderer: inout some Renderer) {
			renderer.append(start: Tag.self, attributes: [], terminator: nil)
			renderer.append(start: Location.self, attributes: [], terminator: nil)
			renderer.append(text: address)
			renderer.append(end: Location.self)
			renderer.append(end: Tag.self)
		}
	}
}
