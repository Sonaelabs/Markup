//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	/// A type representing the response status, or range of statuses, that an `hx-status` attribute applies to.
	public struct Status: RawRepresentable, Sendable {

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension HTMX.Status {

	/// Matches all client errors, `4xx`.
	@inlinable public static var clientError: Self { .prefix(4) }

	/// Matches all server errors, `5xx`.
	@inlinable public static var serverError: Self { .prefix(5) }

	/// Matches all statuses that start with the given digits, e.g. `5xx` for `5` and `50x` for `50`.
	///
	/// - Parameter digits: The first digit or the first two digits of the status.
	@inlinable public static func prefix(_ digits: Int) -> Self {
		assert((1...5).contains(digits) || (10...59).contains(digits), "A status prefix must be the first one or two digits of a status: \(digits)")
		let placeholder = digits < 10 ? "xx" : "x"
		return .init(rawValue: "\(digits)\(placeholder)")
	}
}

// MARK: -

extension HTMX.Status: ExpressibleByIntegerLiteral {

	/// Creates an instance that matches an exact status using an integer literal.
	@inlinable public init(integerLiteral value: Int) {
		assert((100...599).contains(value), "A status must be between 100 and 599: \(value)")
		self.init(rawValue: "\(value)")
	}
}
