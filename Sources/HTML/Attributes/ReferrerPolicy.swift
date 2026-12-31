//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies how much of the page's URL is sent in the `Referer` header.
	public enum ReferrerPolicy: String, Sendable {

		/// Sends nothing.
		case noReferrer = "no-referrer"

		/// Sends the full URL, but nothing when going from HTTPS to HTTP.
		case noReferrerWhenDowngrade = "no-referrer-when-downgrade"

		/// Sends the full URL to the same origin, and nothing to other origins.
		case sameOrigin = "same-origin"

		/// Sends only the origin.
		case origin

		/// Sends only the origin, but nothing when going from HTTPS to HTTP.
		case strictOrigin = "strict-origin"

		/// Sends the full URL to the same origin, and only the origin to other origins.
		case originWhenCrossOrigin = "origin-when-cross-origin"

		/// Sends the full URL to the same origin, and only the origin to other origins,
		/// but nothing when going from HTTPS to HTTP.
		case strictOriginWhenCrossOrigin = "strict-origin-when-cross-origin"

		/// Sends the full URL to every origin, even when going from HTTPS to HTTP.
		case unsafeURL = "unsafe-url"
	}
}
