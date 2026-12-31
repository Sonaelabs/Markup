//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing the coordinate system of a gradient.
	public enum GradientUnits: String, Sendable {

		/// Uses the coordinate system of the element that refers to the gradient.
		case userSpaceOnUse

		/// Uses the bounding box of the element that refers to the gradient.
		case objectBoundingBox
	}
}
