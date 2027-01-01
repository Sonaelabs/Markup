//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing the transform that `animateTransform` changes.
	public enum AnimationTransform: String, Sendable {

		/// Values are `x` or `x y`.
		case translate

		/// Values are `factor` or `x y`.
		case scale

		/// Values are `angle` or `angle x y`, where `x` and `y` are the center.
		case rotate

		/// Values are an angle in degrees.
		case skewX

		/// Values are an angle in degrees.
		case skewY
	}
}
