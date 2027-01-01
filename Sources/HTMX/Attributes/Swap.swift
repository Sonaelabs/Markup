//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

extension HTMX {

	/// A type representing how to swap elements.
	public struct Swap: RawRepresentable, Sendable {

		/// A type representing a swap strategy.
		public enum Strategy: String, Sendable {

			/// Replaces the inner HTML of the target element.
			case innerHTML

			/// Replaces the entire target element with the response.
			case outerHTML

			/// Replaces the text content of the target element, without parsing the response as HTML.
			case textContent

			/// Before the target element.
			case beforeBegin = "beforebegin"

			/// Before the first child of the target element.
			case afterBegin = "afterbegin"

			/// After the last child of the target element.
			case beforeEnd = "beforeend"

			/// After the target element.
			case afterEnd = "afterend"

			/// Morphs content inside element, preserving state and focus.
			case innerMorph

			/// Morphs entire element, preserving state and focus.
			case outerMorph

			/// Morphs the target’s attributes, then replaces its children.
			case outerSync

			/// Deletes the target element.
			case delete

			/// Does not append content.
			case none
		}

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}

		/// Creates an instance using a swap strategy.
		@inlinable public init(strategy: Strategy) {
			rawValue = strategy.rawValue
		}
	}
}

// MARK: - Styles

extension HTMX.Swap {

	/// Applies default from `htmx.config.defaultSwap`.
	@inlinable public static var `default`: Self { "" }

	/// Replace inner HTML of the target element.
	@inlinable public static var innerHTML: Self { .init(strategy: .innerHTML) }

	/// Replace entire target element with the response.
	@inlinable public static var outerHTML: Self { .init(strategy: .outerHTML) }

	/// Replace text content of the target element, without parsing the response as HTML.
	@inlinable public static var textContent: Self { .init(strategy: .textContent) }

	/// Insert response before the target element.
	@inlinable public static var beforeBegin: Self { .init(strategy: .beforeBegin) }

	/// Insert response before the first child of the target element.
	@inlinable public static var afterBegin: Self { .init(strategy: .afterBegin) }

	/// Insert response after the last child of the target element.
	@inlinable public static var beforeEnd: Self { .init(strategy: .beforeEnd) }

	/// Insert response after the target element.
	@inlinable public static var afterEnd: Self { .init(strategy: .afterEnd) }

	/// Morphs content inside element, preserving state and focus.
	@inlinable public static var innerMorph: Self { .init(strategy: .innerMorph) }

	/// Morphs entire element, preserving state and focus.
	@inlinable public static var outerMorph: Self { .init(strategy: .outerMorph) }

	/// Morphs the target’s attributes, then replaces its children.
	@inlinable public static var outerSync: Self { .init(strategy: .outerSync) }

	/// Deletes target element regardless of the response.
	@inlinable public static var delete: Self { .init(strategy: .delete) }

	/// Does not append content from response (out of band items will still be processed).
	@inlinable public static var none: Self { .init(strategy: .none) }
}

// MARK: - Modifier

extension HTMX.Swap {

	/// Specifies the element to swap, overriding `hx-target`.
	@inlinable public consuming func target(_ selector: consuming HTMX.ElementSelector) -> Self {
		appending("target", selector.rawValue.quotedModifierValue)
	}

	/// Specifies whether to remove the outermost element of the response before the swap.
	@inlinable public consuming func strip(_ enable: consuming Bool = true) -> Self {
		appending("strip", .init(enable))
	}

	/// Specifies whether to also swap when the response has no content left, e.g. after its out of band items were removed.
	@inlinable public consuming func swapEmpty(_ enable: consuming Bool = true) -> Self {
		appending("swapEmpty", .init(enable))
	}

	/// Specifies use of the new View Transitions API when a swap occurs.
	@inlinable public consuming func transition(_ enable: consuming Bool = true) -> Self {
		appending("transition", .init(enable))
	}

	/// Specifies the delay between receiving the response and swapping it in.
	@inlinable public consuming func swap(_ delay: consuming Duration) -> Self {
		appending("swap", delay.cssTime)
	}

	/// Specifies the delay between swapping the response in and settling it.
	@inlinable public consuming func settle(_ delay: consuming Duration) -> Self {
		appending("settle", delay.cssTime)
	}

	/// Specifies whether to ignore the title in the response, leaving the title of the page unchanged.
	@inlinable public consuming func ignoreTitle(_ enable: consuming Bool = true) -> Self {
		appending("ignoreTitle", .init(enable))
	}

	/// Specifies to scroll the content of the target element to its top or bottom.
	@inlinable public consuming func scroll(_ direction: consuming HTMX.Direction) -> Self {
		appending("scroll", direction.rawValue)
	}

	/// Specifies to scroll the content of the selected element to its top or bottom.
	@inlinable public consuming func scroll(_ direction: consuming HTMX.Direction, _ selector: consuming HTMX.ElementSelector) -> Self {
		appending("scroll", direction.rawValue).appending("scrollTarget", selector.rawValue.quotedModifierValue)
	}

	/// Specifies to scroll the top or bottom of the target element into view.
	@inlinable public consuming func show(_ direction: consuming HTMX.Direction) -> Self {
		appending("show", direction.rawValue)
	}

	/// Specifies to scroll the top or bottom of the selected element into view.
	@inlinable public consuming func show(_ direction: consuming HTMX.Direction, _ selector: consuming HTMX.ElementSelector) -> Self {
		appending("show", direction.rawValue).appending("showTarget", selector.rawValue.quotedModifierValue)
	}

	/// Specifies whether to scroll to the focused element when its focus is restored after the swap.
	@inlinable public consuming func focusScroll(_ enable: consuming Bool) -> Self {
		appending("focusScroll", .init(enable))
	}

	/// Specifies not to scroll the target element into view.
	@inlinable public consuming func showNone() -> Self {
		appending("show", "none")
	}

	

	@usableFromInline consuming func appending(_ modifier: consuming String, _ others: String...) -> Self {
		if !rawValue.isEmpty {
			rawValue.append(" ")
		}

		rawValue.append(modifier)

		for other in others {
			rawValue.append(":")
			rawValue.append(other)
		}

		return self
	}
}

// MARK: -

extension HTMX.Swap: ExpressibleByStringLiteral {

	/// Creates an instance using a string literal.
	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
