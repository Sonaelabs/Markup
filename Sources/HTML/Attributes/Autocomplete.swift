//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// A type representing the `autocomplete` attribute.
	public struct Autocomplete: RawRepresentable, Sendable {

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension HTML.Autocomplete {

	/// Creates a `on` attribute.
	@inlinable public static var on: Self {
		.init(rawValue: "on")
	}

	/// Creates a `off` attribute.
	@inlinable public static var off: Self {
		.init(rawValue: "off")
	}
}

// MARK: -

extension HTML.Autocomplete {

	/// Creates a `name` attribute.
	@inlinable public static var name: Self {
		.init(rawValue: "name")
	}

	/// Creates a `username` attribute.
	@inlinable public static var username: Self {
		.init(rawValue: "username")
	}

	/// Creates an `email` attribute.
	@inlinable public static var email: Self {
		.init(rawValue: "email")
	}

	/// Creates a `current-password` attribute.
	@inlinable public static var currentPassword: Self {
		.init(rawValue: "current-password")
	}

	/// Creates a `new-password` attribute.
	@inlinable public static var newPassword: Self {
		.init(rawValue: "new-password")
	}

	/// Creates a `one-time-code` attribute.
	@inlinable public static var oneTimeCode: Self {
		.init(rawValue: "one-time-code")
	}

	/// Creates a `tel` attribute.
	@inlinable public static var tel: Self {
		.init(rawValue: "tel")
	}

	/// Creates an `organization` attribute.
	@inlinable public static var organization: Self {
		.init(rawValue: "organization")
	}
}

// MARK: -

extension HTML.Autocomplete: ExpressibleByStringLiteral {

	/// Creates an instance using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
