//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

extension Attribute where Tag == Sitemap.XML {

	/// Creates a `version` attribute with the XML version, `1.0`.
	@inlinable public static var version: Self {
		.init(name: "version", value: "1.0")
	}

	/// Creates an `encoding` attribute with `UTF-8`, the encoding that is always used for rendering.
	@inlinable public static var encoding: Self {
		.init(name: "encoding", value: "UTF-8")
	}
}

// MARK: -

extension Attribute where Tag == Sitemap.Urlset {

	/// Creates an `xmlns` attribute with the sitemap namespace, `http://www.sitemaps.org/schemas/sitemap/0.9`.
	@inlinable public static var xmlns: Self {
		.init(name: "xmlns", value: "http://www.sitemaps.org/schemas/sitemap/0.9")
	}
}
