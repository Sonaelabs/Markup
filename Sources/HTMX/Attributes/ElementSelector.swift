//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	/// A type representing an element query selector.
	public struct ElementSelector: QuerySelector, Sendable {

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension HTMX.ElementSelector {

	/// Creates a `next` selector.
	@inlinable public static var next: Self { "next" }

	/// Creates a `previous` selector.
	@inlinable public static var previous: Self { "previous" }

	/// Creates a `host` selector, which matches the element that owns the current shadow root.
	@inlinable public static var host: Self { "host" }

	/// Creates a `findAll ...` selector, which matches all matching children.
	///
	/// Attributes with a single target, such as `hx-target`, only use the first match.
	@inlinable public static func findAll(_ selector: consuming String) -> Self {
		.init(rawValue: "findAll").appending(selector)
	}

	/// Creates a `global ...` selector, which searches the whole document instead of only the current shadow root.
	///
	/// In a list of selectors, `global` has to come first and applies to the whole list.
	@inlinable public static func global(_ selector: consuming Self) -> Self {
		.init(rawValue: "global").appending(selector.rawValue)
	}

}

// MARK: -

extension HTMX.ElementSelector: ExpressibleByStringLiteral {

	/// Creates an instance using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
