//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing a value of an animated attribute, e.g. `4`, `100%` or `"green"`.
	///
	/// The values of `animateTransform` are written without the name of the transform, e.g. `"360 12 12"`.
	public struct AnimationValue: RawRepresentable, SVG.PercentRepresentable, Sendable {

		public let rawValue: String

		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension SVG.AnimationValue: ExpressibleByIntegerLiteral {

	@inlinable public init(integerLiteral value: Int) {
		self.init(rawValue: .init(value))
	}
}

// MARK: -

extension SVG.AnimationValue: ExpressibleByFloatLiteral {

	@inlinable public init(floatLiteral value: Double) {
		self.init(rawValue: value.formatted)
	}
}

// MARK: -

extension SVG.AnimationValue: ExpressibleByStringLiteral {

	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
