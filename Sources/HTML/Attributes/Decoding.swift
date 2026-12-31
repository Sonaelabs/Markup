//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies how an image is decoded.
	public enum Decoding: String, Sendable {

		/// Decodes the image together with the other content, so that they appear at the same time.
		case sync

		/// Decodes the image separately, so that the other content doesn't wait for it.
		case async

		/// Leaves the decision to the browser.
		case auto
	}
}
