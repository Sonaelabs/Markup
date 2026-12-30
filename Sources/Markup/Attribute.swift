//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

/// A structure representing an attribute in a markup document.
public struct Attribute<Tag>: Equatable, Sendable {

	/// The value of an attribute.
	public enum Value: Hashable, Sendable {

		/// An empty value.
		case empty

		/// A string value.
		case text(String)
	}

	/// The name of the attribute.
	public let name: String

	/// The value of the attribute.
	public let value: Value

	/// Creates an attribute with a name and a value.
	///
	/// In debug builds, an assertion checks that the name is not empty and contains
	/// no whitespace, no control characters and none of `"`, `'`, `>`, `/` and `=`.
	@inlinable public init(name: consuming String, value: consuming String) {
		assert(name.isAttributeName, "An attribute name must not be empty or contain whitespace, control characters, quotes, `>`, `/` or `=`: \(name)")
		self.value = .text(value)
		self.name = name
	}

	/// Creates an attribute with a name and no value.
	///
	/// In debug builds, an assertion checks that the name is not empty and contains
	/// no whitespace, no control characters and none of `"`, `'`, `>`, `/` and `=`.
	@inlinable public init(name: consuming String) {
		assert(name.isAttributeName, "An attribute name must not be empty or contain whitespace, control characters, quotes, `>`, `/` or `=`: \(name)")
		self.value = .empty
		self.name = name
	}
}

// MARK: -

extension Attribute.Value: ExpressibleByStringLiteral {

	/// Creates a text value from a string literal.
	@inlinable public init(stringLiteral value: String) {
		self = .text(value)
	}
}

// MARK: -

extension Attribute {

	/// Creates an attribute with a single raw value.
	///
	/// - Parameters:
	///   - name: The name of the attribute.
	///   - value: A raw representable value whose raw value is a string.
	/// - Returns: An `Attribute` instance representing a single string value.
	@inlinable public init<Value: RawRepresentable>(name: consuming String, value: consuming Value) where Value.RawValue == String {
		self.init(name: name, value: value.rawValue)
	}

	/// Creates an attribute with multiple raw values.
	///
	/// - Parameters:
	///   - name: The name of the attribute.
	///   - values: An array of raw representable values whose raw value is a string.
	///   - separator: A separator to join the values.
	/// - Returns: An `Attribute` instance representing a single string value.
	@inlinable public init<Value: RawRepresentable>(name: consuming String, values: consuming [Value], separator: consuming String) where Value.RawValue == String {
		let joinedValue = values.map(\.rawValue).joined(separator: separator)
		self.init(name: name, value: joinedValue)
	}

	/// Creates an attribute with a single string value.
	///
	/// - Parameters:
	///   - name: The name of the attribute.
	///   - value: A value that can be converted to a string.
	/// - Returns: An `Attribute` instance representing the single string value.
	@inlinable public init<Value: LosslessStringConvertible>(name: consuming String, value: consuming Value) {
		self.init(name: name, value: .init(value))
	}
}

// MARK: -

extension Attribute {

	/// Returns this attribute if the condition holds, otherwise `nil`.
	@inlinable public consuming func when(_ condition: Bool) -> Self? {
		condition ? self : nil
	}
}

// MARK: -

extension String {

	/// Whether the string can be written as an attribute name without breaking the markup.
	@usableFromInline var isAttributeName: Bool {
		!isEmpty && unicodeScalars.allSatisfy(\.isAllowedInAttributeName)
	}
}

// MARK: -

extension Unicode.Scalar {

	/// Whether the scalar is allowed in an attribute name.
	fileprivate var isAllowedInAttributeName: Bool {
		switch self {
			case "\"", "'", ">", "/", "=": false
			default: !properties.isWhitespace && properties.generalCategory != .control
		}
	}
}
