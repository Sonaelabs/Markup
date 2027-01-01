//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing what starts an animation.
	///
	/// It is an event such as `"click"`, or the begin or end of another animation, e.g. `"grow.end"`.
	public struct AnimationBegin: RawRepresentable, Sendable {

		public let rawValue: String

		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension SVG.AnimationBegin {

	/// Waits until a script starts the animation.
	public static var indefinite: Self { .init(rawValue: "indefinite") }
}

// MARK: -

extension SVG.AnimationBegin: ExpressibleByStringLiteral {

	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
