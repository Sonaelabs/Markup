//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies the kind of marker used in an ordered list.
	public enum ListType: String, Sendable {

		/// Decimal numbers (1, 2, 3).
		case decimal = "1"

		/// Lowercase letters (a, b, c).
		case lowerAlpha = "a"

		/// Uppercase letters (A, B, C).
		case upperAlpha = "A"

		/// Lowercase roman numerals (i, ii, iii).
		case lowerRoman = "i"

		/// Uppercase roman numerals (I, II, III).
		case upperRoman = "I"
	}
}
