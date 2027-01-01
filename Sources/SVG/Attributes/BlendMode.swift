//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing how `feBlend` mixes two inputs. The top layer is `in`, the bottom layer is `in2`.
	public enum BlendMode: String, Sendable {

		/// Shows only the top layer.
		case normal

		/// Multiplies the colors. The result is darker.
		case multiply

		/// Multiplies the inverted colors. The result is lighter.
		case screen

		/// Multiplies dark and screens light colors of the bottom layer.
		case overlay

		/// Uses the darker color.
		case darken

		/// Uses the lighter color.
		case lighten

		/// Brightens the bottom layer to reflect the top layer.
		case colorDodge = "color-dodge"

		/// Darkens the bottom layer to reflect the top layer.
		case colorBurn = "color-burn"

		/// Multiplies dark and screens light colors of the top layer.
		case hardLight = "hard-light"

		/// Darkens or lightens softly, depending on the top layer.
		case softLight = "soft-light"

		/// Subtracts the darker from the lighter color.
		case difference

		/// Like `difference`, with less contrast.
		case exclusion

		/// Uses the hue of the top layer.
		case hue

		/// Uses the saturation of the top layer.
		case saturation

		/// Uses the hue and saturation of the top layer.
		case color

		/// Uses the luminosity of the top layer.
		case luminosity
	}
}
