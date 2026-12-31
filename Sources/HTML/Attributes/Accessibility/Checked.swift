//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension ARIA {

	/// A type representing checked state.
	public enum Checked: String, Sendable {

		/// Specifies support for being checked but is not currently checked.
		case `false`

		/// Specifies a mixed mode value for a tri-state checkbox.
		case mixed

		/// Specifies is checked.
		case `true`
	}
}

// MARK: -

extension ARIA.Checked: ExpressibleByBooleanLiteral {

	/// Creates an instance using a boolean literal.
	@inlinable public init(booleanLiteral value: Bool) {
		self = value ? .true : .false
	}
}
