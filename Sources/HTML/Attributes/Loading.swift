//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies when an image or frame is loaded.
	public enum Loading: String, Sendable {

		/// Loads the resource immediately.
		case eager

		/// Loads the resource once it is close to being visible.
		case lazy
	}
}
