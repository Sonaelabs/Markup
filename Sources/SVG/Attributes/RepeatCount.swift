//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing how often an animation runs.
	public struct RepeatCount: RawRepresentable, Sendable {

		public let rawValue: String

		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension SVG.RepeatCount {

	/// Repeats the animation forever.
	public static var indefinite: Self { .init(rawValue: "indefinite") }
}

// MARK: -

extension SVG.RepeatCount: ExpressibleByIntegerLiteral {

	@inlinable public init(integerLiteral value: Int) {
		self.init(rawValue: .init(value))
	}
}

// MARK: -

extension SVG.RepeatCount: ExpressibleByFloatLiteral {

	@inlinable public init(floatLiteral value: Double) {
		self.init(rawValue: value.formatted)
	}
}
