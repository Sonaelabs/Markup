//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	/// A JSON value.
	public enum JSON: Sendable {

		/// A string.
		case string(String)

		/// A whole number.
		case integer(Int)

		/// A floating-point number. Must be finite.
		case number(Double)

		/// A Boolean value.
		case bool(Bool)

		/// A list of values.
		case array([JSON])

		/// A list of key-value pairs, which keeps the order of the keys.
		case object([(key: String, value: JSON)])
	}
}

// MARK: -

extension HTMX.JSON {

	/// The value as JSON text.
	///
	/// In debug builds, an assertion checks that numbers are finite.
	@usableFromInline var encoded: String {
		switch self {
			case .string(let value):
				return value.jsonStringLiteral
			case .integer(let value):
				return String(value)
			case .number(let value):
				assert(value.isFinite, "A JSON number must be finite: \(value)")
				return String(value)
			case .bool(let value):
				return String(value)
			case .array(let values):
				let joined = values.map(\.encoded).joined(separator: ", ")
				return "[\(joined)]"
			case .object(let pairs):
				let joined = pairs.map { "\($0.key.jsonStringLiteral): \($0.value.encoded)" }.joined(separator: ", ")
				return "{\(joined)}"
		}
	}
}

// MARK: -

extension HTMX.JSON: ExpressibleByStringInterpolation {

	/// Creates a string using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self = .string(value)
	}
}

// MARK: -

extension HTMX.JSON: ExpressibleByIntegerLiteral {

	/// Creates a whole number using an integer literal.
	@inlinable public init(integerLiteral value: Int) {
		self = .integer(value)
	}
}

// MARK: -

extension HTMX.JSON: ExpressibleByFloatLiteral {

	/// Creates a floating-point number using a float literal.
	@inlinable public init(floatLiteral value: Double) {
		self = .number(value)
	}
}

// MARK: -

extension HTMX.JSON: ExpressibleByBooleanLiteral {

	/// Creates a Boolean value using a Boolean literal.
	@inlinable public init(booleanLiteral value: Bool) {
		self = .bool(value)
	}
}

// MARK: -

extension HTMX.JSON: ExpressibleByArrayLiteral {

	/// Creates an array using an array literal.
	@inlinable public init(arrayLiteral elements: HTMX.JSON...) {
		self = .array(elements)
	}
}

// MARK: -

extension HTMX.JSON: ExpressibleByDictionaryLiteral {

	/// Creates an object using a dictionary literal. Keeps the order of the keys.
	@inlinable public init(dictionaryLiteral elements: (String, HTMX.JSON)...) {
		self = .object(elements.map { (key: $0.0, value: $0.1) })
	}
}
