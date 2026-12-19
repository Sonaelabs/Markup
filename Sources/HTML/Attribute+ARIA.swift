//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

public enum ARIA {}

// MARK: -

extension Attribute where Tag: HTML.Tag {

	/// A namespace for aria attributes.
	public enum aria {}

	/// Creates a `role` attribute.
	@inlinable public static func role(_ role: consuming Role) -> Attribute<Tag> {
		.init(name: "role", value: role)
	}
}

// MARK: -

extension Attribute.aria {

	/// Creates an `aria-atomic` attribute.
	@inlinable public static func atomic(_ atomic: consuming Bool) -> Attribute<Tag> {
		.init(name: "aria-atomic", value: atomic)
	}

	/// Creates an `aria-busy` attribute.
	@inlinable public static func busy(_ busy: consuming Bool) -> Attribute<Tag> {
		.init(name: "aria-busy", value: busy)
	}

	/// Creates an `aria-controls` attribute.
	@inlinable public static func controls(_ id: consuming Identifier) -> Attribute<Tag> {
		.init(name: "aria-controls", value: id)
	}

	/// Creates an `aria-controls` attribute.
	@inlinable public static func controls(_ ids: consuming [Identifier]) -> Attribute<Tag> {
		.init(name: "aria-controls", values: ids, separator: " ")
	}

	/// Creates an `aria-controls` attribute.
	@inlinable public static func controls(_ ids: Identifier...) -> Attribute<Tag> {
		.init(name: "aria-controls", values: ids, separator: " ")
	}

	/// Creates an `aria-current` attribute.
	@inlinable public static func current(_ current: consuming Current?) -> Attribute<Tag>? {
		guard let current, current != .false else { return nil }
		return .init(name: "aria-current", value: current)
	}

	/// Creates an `aria-describedby` attribute.
	@inlinable public static func described(by id: consuming Identifier) -> Attribute<Tag> {
		.init(name: "aria-describedby", value: id)
	}

	/// Creates an `aria-describedby` attribute.
	@inlinable public static func described(by ids: consuming [Identifier]) -> Attribute<Tag> {
		.init(name: "aria-describedby", values: ids, separator: " ")
	}

	/// Creates an `aria-describedby` attribute.
	@inlinable public static func described(by ids: Identifier...) -> Attribute<Tag> {
		.init(name: "aria-describedby", values: ids, separator: " ")
	}

	/// Creates an `aria-describedby` attribute if value is not `nil`.
	@inlinable public static func described(by id: consuming Identifier?) -> Attribute<Tag>? {
		guard let id else { return nil }
		return .aria.described(by: id)
	}

	/// Creates an `aria-disabled="true"` attribute.
	@inlinable public static var disabled: Attribute<Tag> {
		.init(name: "aria-disabled", value: true)
	}

	/// Creates an `aria-haspopup` attribute.
	@inlinable public static func hasPopup(_ haspopup: consuming HasPopup) -> Attribute<Tag> {
		.init(name: "aria-haspopup", value: haspopup)
	}

	/// Creates an `aria-hidden="true"` attribute.
	@inlinable public static var hidden: Attribute<Tag> {
		.init(name: "aria-hidden", value: true)
	}

	/// Creates an `aria-invalid="true"` attribute.
	@inlinable public static var invalid: Attribute<Tag> {
		.init(name: "aria-invalid", value: true)
	}

	/// Creates an `aria-invalid` attribute.
	@inlinable public static func invalid(_ invalid: consuming Invalid) -> Attribute<Tag> {
		.init(name: "aria-invalid", value: invalid)
	}

	/// Creates an `aria-label` attribute.
	@inlinable public static func label(_ label: consuming String) -> Attribute<Tag> {
		.init(name: "aria-label", value: label)
	}

	/// Creates a localized `aria-label` attribute.
	@inlinable public static func label(localized label: consuming LocalizedText) -> Attribute<Tag> {
		.init(name: "aria-label", value: label)
	}

	/// Creates an `aria-description` attribute.
	@inlinable public static func description(_ description: consuming String) -> Attribute<Tag> {
		.init(name: "aria-description", value: description)
	}

	/// Creates a localized `aria-description` attribute.
	@inlinable public static func description(localized description: consuming LocalizedText) -> Attribute<Tag> {
		.init(name: "aria-description", value: description)
	}

	/// Creates an `aria-placeholder` attribute.
	@inlinable public static func placeholder(_ placeholder: consuming String) -> Attribute<Tag> {
		.init(name: "aria-placeholder", value: placeholder)
	}

	/// Creates a localized `aria-placeholder` attribute.
	@inlinable public static func placeholder(localized placeholder: consuming LocalizedText) -> Attribute<Tag> {
		.init(name: "aria-placeholder", value: placeholder)
	}

	/// Creates an `aria-roledescription` attribute.
	@inlinable public static func roleDescription(_ description: consuming String) -> Attribute<Tag> {
		.init(name: "aria-roledescription", value: description)
	}

	/// Creates a localized `aria-roledescription` attribute.
	@inlinable public static func roleDescription(localized description: consuming LocalizedText) -> Attribute<Tag> {
		.init(name: "aria-roledescription", value: description)
	}

	/// Creates an `aria-valuetext` attribute.
	@inlinable public static func valueText(_ text: consuming String) -> Attribute<Tag> {
		.init(name: "aria-valuetext", value: text)
	}

	/// Creates a localized `aria-valuetext` attribute.
	@inlinable public static func valueText(localized text: consuming LocalizedText) -> Attribute<Tag> {
		.init(name: "aria-valuetext", value: text)
	}

	/// Creates an `aria-labelledby` attribute.
	@inlinable public static func labelled(by id: consuming Identifier) -> Attribute<Tag> {
		.init(name: "aria-labelledby", value: id)
	}

	/// Creates an `aria-labelledby` attribute.
	@inlinable public static func labelled(by ids: consuming [Identifier]) -> Attribute<Tag> {
		.init(name: "aria-labelledby", values: ids, separator: " ")
	}

	/// Creates an `aria-labelledby` attribute.
	@inlinable public static func labelled(by ids: Identifier...) -> Attribute<Tag> {
		.init(name: "aria-labelledby", values: ids, separator: " ")
	}

	/// Creates an `aria-live` attribute.
	@inlinable public static func live(_ live: consuming Live) -> Attribute<Tag> {
		.init(name: "aria-live", value: live)
	}
}

// MARK: -

extension Attribute.aria {

	/// Creates an `aria-expanded` attribute.
	@inlinable public static func expanded(_ expanded: consuming Bool) -> Attribute<Tag> {
		.init(name: "aria-expanded", value: expanded)
	}

	/// Creates an `aria-modal="true"` attribute.
	@inlinable public static var modal: Attribute<Tag> {
		.init(name: "aria-modal", value: true)
	}

	/// Creates an `aria-pressed` attribute.
	@inlinable public static func pressed(_ pressed: consuming Pressed) -> Attribute<Tag> {
		.init(name: "aria-pressed", value: pressed)
	}

	/// Creates an `aria-sort` attribute.
	@inlinable public static func sort(_ sort: consuming Sort) -> Attribute<Tag> {
		.init(name: "aria-sort", value: sort)
	}
}
