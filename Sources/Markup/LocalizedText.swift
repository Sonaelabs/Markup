//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

/// A node representing localized text.
public struct LocalizedText: Node, Hashable, Sendable {

	/// An argument for a localized string.
	public enum Argument: Hashable, Sendable {
		case string(String)
		case integer(Int)
	}

	/// The key to a localized string.
	public let key: String

	/// The arguments for localized string.
	public let arguments: [Argument]

	/// Creates a new localized text node.
	///
	/// - Parameters:
	///   - key: The key to the localized string.
	///   - arguments: The arguments for the localized string.
	@inlinable public init(key: String, arguments: [Argument] = []) {
		self.arguments = arguments
		self.key = key
	}

	/// Renders the text element using the given renderer.
	///
	/// - Parameter renderer: A renderer used for rendering.
	@inlinable public consuming func render(using renderer: inout some Renderer) {
		renderer.append(localized: self)
	}
}

// MARK: -

extension LocalizedText.Argument: ExpressibleByIntegerLiteral {

	/// Creates an instance using an integer literal.
	@inlinable public init(integerLiteral value: Int) {
		self = .integer(value)
	}
}

// MARK: -

extension LocalizedText.Argument: ExpressibleByStringLiteral {

	/// Creates an instance using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self = .string(value)
	}
}
