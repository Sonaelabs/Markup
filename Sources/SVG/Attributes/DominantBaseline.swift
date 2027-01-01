//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing the baseline that text is aligned to vertically.
	public enum DominantBaseline: String, Sendable {

		/// Uses the baseline of the writing mode, which is `alphabetic` for horizontal text.
		case auto

		/// Uses the bottom of letters such as `x`.
		case alphabetic

		/// Uses the bottom of ideographic characters.
		case ideographic

		/// Uses the middle of lowercase letters such as `x`.
		case middle

		/// Uses the middle of the em box.
		case central

		/// Uses the baseline of mathematical characters.
		case mathematical

		/// Uses the baseline of hanging scripts such as Devanagari.
		case hanging

		/// Uses the top of the em box.
		case textTop = "text-top"

		/// Uses the bottom of the em box.
		case textBottom = "text-bottom"
	}
}
