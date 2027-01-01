//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

public enum OpenGraph {}

// MARK: -

extension Attribute where Tag == HTML.Meta {

	/// A namespace for Open Graph properties.
	///
	/// A member only names the property. The value belongs in `content`,
	/// e.g. `meta(.og.title, .content("Contact"))`.
	public enum og {}
}

// MARK: - Basic

extension Attribute.og {

	/// Creates a `property` attribute for `og:title`, the title of the page, without the name of the site.
	@inlinable public static var title: Attribute<Tag> {
		.init(name: "property", value: "og:title")
	}

	/// Creates a `property` attribute for `og:type`, the type of the page, e.g. `.content(.website)`.
	@inlinable public static var type: Attribute<Tag> {
		.init(name: "property", value: "og:type")
	}

	/// Creates a `property` attribute for `og:url`, the canonical URL of the page.
	@inlinable public static var url: Attribute<Tag> {
		.init(name: "property", value: "og:url")
	}

	/// Creates a `property` attribute for `og:description`, a description of the page in one or two sentences.
	@inlinable public static var description: Attribute<Tag> {
		.init(name: "property", value: "og:description")
	}

	/// Creates a `property` attribute for `og:site_name`, the name of the site that the page belongs to.
	@inlinable public static var siteName: Attribute<Tag> {
		.init(name: "property", value: "og:site_name")
	}

	/// Creates a `property` attribute for `og:locale`, the locale of the page, e.g. `en_US`.
	@inlinable public static var locale: Attribute<Tag> {
		.init(name: "property", value: "og:locale")
	}

	/// Creates a `property` attribute for `og:locale:alternate`, another locale the page is available in. Can be repeated.
	@inlinable public static var localeAlternate: Attribute<Tag> {
		.init(name: "property", value: "og:locale:alternate")
	}

	/// Creates a `property` attribute for `og:determiner`, the word before the title in a sentence, e.g. `.content(.the)`.
	@inlinable public static var determiner: Attribute<Tag> {
		.init(name: "property", value: "og:determiner")
	}
}

// MARK: - Image

extension Attribute.og {

	/// Creates a `property` attribute for `og:image`, the URL of an image for the page. Can be repeated.
	///
	/// The other image properties describe the last `image` before them.
	@inlinable public static var image: Attribute<Tag> {
		.init(name: "property", value: "og:image")
	}

	/// Creates a `property` attribute for `og:image:secure_url`, the HTTPS URL of the image.
	@inlinable public static var imageSecureURL: Attribute<Tag> {
		.init(name: "property", value: "og:image:secure_url")
	}

	/// Creates a `property` attribute for `og:image:type`, the MIME type of the image, e.g. `image/png`.
	@inlinable public static var imageType: Attribute<Tag> {
		.init(name: "property", value: "og:image:type")
	}

	/// Creates a `property` attribute for `og:image:width`, the width of the image in pixels.
	@inlinable public static var imageWidth: Attribute<Tag> {
		.init(name: "property", value: "og:image:width")
	}

	/// Creates a `property` attribute for `og:image:height`, the height of the image in pixels.
	@inlinable public static var imageHeight: Attribute<Tag> {
		.init(name: "property", value: "og:image:height")
	}

	/// Creates a `property` attribute for `og:image:alt`, a description of what is in the image, not a caption.
	@inlinable public static var imageAlt: Attribute<Tag> {
		.init(name: "property", value: "og:image:alt")
	}
}

// MARK: - Content

extension Attribute where Tag == HTML.Meta {

	/// Specifies the value of `og:type`.
	@inlinable public static func content(_ value: consuming OpenGraph.ObjectType) -> Self {
		.init(name: "content", value: value)
	}

	/// Specifies the value of `og:determiner`.
	@inlinable public static func content(_ value: consuming OpenGraph.Determiner) -> Self {
		.init(name: "content", value: value)
	}
}
