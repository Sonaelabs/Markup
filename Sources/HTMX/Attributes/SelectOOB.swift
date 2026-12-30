//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	/// A type representing an element to select from the response for an out of band swap.
	///
	/// A selector must not contain a comma or a colon. htmx splits the value there and has no way to quote it.
	public struct SelectOOB: RawRepresentable, Sendable {

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension HTMX.SelectOOB {

	/// Selects an element and swaps it using a swap strategy.
	///
	/// - Parameters:
	///   - selector: A selector for the element. It must not contain a comma or a colon.
	///   - strategy: The strategy used to swap the element.
	@inlinable public static func element(_ selector: String, _ strategy: HTMX.Swap.Strategy) -> Self {
		.init(rawValue: "\(selector):\(strategy.rawValue)")
	}
}

// MARK: -

extension HTMX.SelectOOB: ExpressibleByStringLiteral {

	/// Creates an instance using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
