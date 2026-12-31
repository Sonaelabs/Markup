//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	/// A type representing what an `hx-status` attribute changes for a matching response.
	public struct StatusOption: RawRepresentable, Sendable {

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}

		@usableFromInline init(_ name: String, _ value: String) {
			// Without quotes, htmx would read the next option as the value of an empty one.
			let quotedValue = value.isEmpty ? "''" : value.quotedModifierValue
			rawValue = "\(name):\(quotedValue)"
		}

		@usableFromInline init(history name: String, _ enable: Bool) {
			// htmx reads a bare `true` as a boolean, but only accepts the string and would use `/true` as the URL.
			let value = enable ? #"'"true"'"# : "false"
			rawValue = "\(name):\(value)"
		}
	}
}

// MARK: -

extension HTMX.StatusOption {

	/// Specifies how to swap the response, overriding `hx-swap`.
	@inlinable public static func swap(_ style: HTMX.Swap) -> Self {
		.init("swap", style.rawValue)
	}

	/// Specifies the element to swap, overriding `hx-target`.
	@inlinable public static func target(_ selector: HTMX.ElementSelector) -> Self {
		.init("target", selector.rawValue)
	}

	/// Specifies the part of the response to swap, overriding `hx-select`.
	@inlinable public static func select(_ selector: String) -> Self {
		.init("select", selector)
	}

	/// Specifies whether to push the URL into the history, overriding `hx-push-url`.
	@inlinable public static func push(_ enable: Bool) -> Self {
		.init(history: "push", enable)
	}

	/// Specifies the URL to push into the history, overriding `hx-push-url`.
	@inlinable public static func push(_ url: String) -> Self {
		.init("push", url)
	}

	/// Specifies whether to replace the URL in the history, overriding `hx-replace-url`.
	@inlinable public static func replace(_ enable: Bool) -> Self {
		.init(history: "replace", enable)
	}

	/// Specifies the URL to replace the current one in the history with, overriding `hx-replace-url`.
	@inlinable public static func replace(_ url: String) -> Self {
		.init("replace", url)
	}

	/// Specifies use of the View Transitions API when the swap occurs.
	@inlinable public static func transition(_ enable: Bool = true) -> Self {
		.init("transition", .init(enable))
	}
}
