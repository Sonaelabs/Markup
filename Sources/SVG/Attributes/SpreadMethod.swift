//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing how a gradient fills the area outside of its bounds.
	public enum SpreadMethod: String, Sendable {

		/// Continues with the first and the last color.
		case pad

		/// Repeats the gradient, alternating between reversed and original direction.
		case reflect

		/// Repeats the gradient in its original direction.
		case `repeat`
	}
}
