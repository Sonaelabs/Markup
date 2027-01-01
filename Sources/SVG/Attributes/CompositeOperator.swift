//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing how `feComposite` combines two inputs.
	public enum CompositeOperator: String, Sendable {

		/// Places `in` over `in2`.
		case over

		/// Shows `in` where it overlaps `in2`.
		case `in`

		/// Shows `in` where it does not overlap `in2`.
		case out

		/// Shows `in` where it overlaps `in2`, and `in2` everywhere else.
		case atop

		/// Shows both inputs where they do not overlap.
		case xor

		/// Adds both inputs.
		case lighter
	}
}
