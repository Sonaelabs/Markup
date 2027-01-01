//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing how text is fitted to its `textLength`.
	public enum LengthAdjust: String, Sendable {

		/// Changes only the space between the glyphs.
		case spacing

		/// Changes the space between the glyphs and stretches the glyphs.
		case spacingAndGlyphs
	}
}
