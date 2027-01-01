//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing what the `values` of `feColorMatrix` mean.
	public enum ColorMatrixType: String, Sendable {

		/// A matrix with 4 rows and 5 columns, written as 20 numbers.
		case matrix

		/// One number for the saturation. `0` is gray, `1` changes nothing.
		case saturate

		/// One angle in degrees that the hue is rotated by.
		case hueRotate

		/// Turns the luminance into the alpha channel. It has no `values`.
		case luminanceToAlpha
	}
}
