//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing what happens after an animation has ended.
	public enum AnimationFill: String, Sendable {

		/// Keeps the last value.
		case freeze

		/// Returns to the value from before the animation.
		case remove
	}
}
