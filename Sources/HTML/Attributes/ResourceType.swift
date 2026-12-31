//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies the type of a preloaded resource.
	public enum ResourceType: String, Sendable {

		/// A resource requested with `fetch()` or `XMLHttpRequest`, e.g. a JSON file.
		case fetch

		/// A font. It also needs `crossOrigin`, even when it comes from the same origin.
		case font

		/// An image.
		case image

		/// A script.
		case script

		/// A stylesheet.
		case style

		/// A WebVTT file, e.g. with subtitles.
		case track
	}
}
