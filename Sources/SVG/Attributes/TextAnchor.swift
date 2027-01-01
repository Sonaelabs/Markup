//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing how text is aligned to its position.
	public enum TextAnchor: String, Sendable {

		/// The text starts at the position.
		case start

		/// The text is centered on the position.
		case middle

		/// The text ends at the position.
		case end
	}
}
