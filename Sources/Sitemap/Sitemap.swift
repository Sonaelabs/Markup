//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
public import Markup

/// A list of pages for search engines, as defined by [sitemaps.org](https://www.sitemaps.org/protocol.html).
///
/// It is a complete XML document, including the declaration, e.g.
/// `Sitemap([Sitemap.Page("https://example.com/en/")]).content.write()`.
public struct Sitemap: Component {
	public protocol Node: Markup.Node {}
	public protocol Tag: TagDefinition {}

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

	@inlinable public var content: some Sitemap.Node {
		xml(.version, .encoding)
		urlset(.xmlns) {
			ForEach(pages) { $0 }
		}
	}
}

// MARK: -

extension Array: Sitemap.Node where Element: Sitemap.Node {}
extension Optional: Sitemap.Node where Wrapped: Sitemap.Node {}

extension Compound: Sitemap.Node where Content: Sitemap.Node {}
extension Conditional: Sitemap.Node where First: Sitemap.Node, Second: Sitemap.Node {}
extension ForEach: Sitemap.Node where Content: Sitemap.Node {}
extension Fragment: Sitemap.Node where repeat each Child: Sitemap.Node {}

extension Comment: Sitemap.Node {}
extension Empty: Sitemap.Node {}
extension Raw: Sitemap.Node {}
extension Text: Sitemap.Node {}

// MARK: -

extension Sitemap {
	public enum XML: Tag { public static let name: StaticString = "?xml" }
	public enum Urlset: Tag { public static let name: StaticString = "urlset" }
	public enum Url: Tag { public static let name: StaticString = "url" }
	public enum Loc: Tag { public static let name: StaticString = "loc" }
}
