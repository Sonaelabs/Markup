//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	public struct Number: RawRepresentable, Sendable {

		public let rawValue: String

		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension SVG.Number: ExpressibleByFloatLiteral {

	/// Creates an instance using a float literal.
	@inlinable public init(floatLiteral value: Double) {
		self.init(rawValue: value.formatted)
	}
}

// MARK: -

extension SVG.Number: ExpressibleByIntegerLiteral {

	/// Creates an instance using an integer literal.
	@inlinable public init(integerLiteral value: Int) {
		self.init(rawValue: .init(value))
	}
}

// MARK: -

extension SVG.Number: ExpressibleByStringLiteral {

	/// Creates an instance using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
