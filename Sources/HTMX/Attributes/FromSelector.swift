//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	/// A type representing an element query selector.
	public struct FromSelector: QuerySelector, Sendable {

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension HTMX.FromSelector {

	/// Creates a `document` selector.
	@inlinable public static var document: Self { "document" }

	/// Creates a `window` selector.
	@inlinable public static var window: Self { "window" }

	/// Creates a `self` selector, which ignores events from child elements.
	///
	/// Not named `self`, because Swift reserves `.self`.
	@inlinable public static var itself: Self { "self" }

	/// Creates an `outside` selector, which only reacts to events outside of the element.
	@inlinable public static var outside: Self { "outside" }

	/// Creates a `next` selector.
	@inlinable public static var next: Self { "next" }

	/// Creates a `previous` selector.
	@inlinable public static var previous: Self { "previous" }

}

// MARK: -

extension HTMX.FromSelector: ExpressibleByStringLiteral {

	/// Creates an instance using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
