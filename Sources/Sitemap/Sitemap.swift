//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
public import Markup

/// A list of pages for search engines, as defined by [sitemaps.org](https://www.sitemaps.org/protocol.html).
///
/// It is a complete XML document, including the declaration, e.g.
/// `Sitemap([Sitemap.Page("https://example.com/en/")]).write()`.
public struct Sitemap: Node {

	@usableFromInline enum Tag: TagDefinition {
		@usableFromInline static var name: StaticString { "urlset" }
	}

	/// The pages in the sitemap.
	@usableFromInline let pages: [Page]

	/// Creates a sitemap with the given pages.
	///
	/// In debug builds, an assertion checks that there are at most 50,000 pages,
	/// because search engines don't accept more in one sitemap.
	///
	/// - Parameter pages: The pages to list.
	@inlinable public init(_ pages: [Page]) {
		assert(pages.count <= 50_000, "A sitemap must not have more than 50000 pages: \(pages.count)")
		self.pages = pages
	}

	/// Renders the XML declaration and the sitemap using the given renderer.
	///
	/// - Parameter renderer: A renderer used for rendering.
	@inlinable public consuming func render(using renderer: inout some Renderer) {
		let namespace = Attribute<Tag>(name: "xmlns", value: "http://www.sitemaps.org/schemas/sitemap/0.9")

		renderer.append(raw: #"<?xml version="1.0" encoding="UTF-8"?>"#)
		renderer.append(start: Tag.self, attributes: [namespace], terminator: nil)
		pages.render(using: &renderer)
		renderer.append(end: Tag.self)
	}
}
