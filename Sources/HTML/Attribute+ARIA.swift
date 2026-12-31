//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

public enum ARIA {}

// MARK: -

extension Attribute where Tag: HTML.Trait.Shared {

	/// A namespace for aria attributes.
	public enum aria {}

	/// Creates a `role` attribute.
	@inlinable public static func role(_ role: consuming ARIA.Role) -> Attribute<Tag> {
		.init(name: "role", value: role)
	}
}

// MARK: -

extension Attribute.aria {

	/// Creates an `aria-activedescendant` attribute.
	@inlinable public static func activeDescendant(_ id: consuming HTML.Identifier) -> Attribute<Tag> {
		.init(name: "aria-activedescendant", value: id)
	}

	/// Creates an `aria-atomic` attribute.
	@inlinable public static func atomic(_ atomic: consuming Bool) -> Attribute<Tag> {
		.init(name: "aria-atomic", value: atomic)
	}

	/// Creates an `aria-busy` attribute.
	@inlinable public static func busy(_ busy: consuming Bool) -> Attribute<Tag> {
		.init(name: "aria-busy", value: busy)
	}

	/// Creates an `aria-controls` attribute.
	@inlinable public static func controls(_ id: consuming HTML.Identifier) -> Attribute<Tag> {
		.init(name: "aria-controls", value: id)
	}

	/// Creates an `aria-controls` attribute.
	@inlinable public static func controls(_ ids: consuming [HTML.Identifier]) -> Attribute<Tag> {
		.init(name: "aria-controls", values: ids, separator: " ")
	}

	/// Creates an `aria-controls` attribute.
	@inlinable public static func controls(_ ids: HTML.Identifier...) -> Attribute<Tag> {
		.init(name: "aria-controls", values: ids, separator: " ")
	}

	/// Creates an `aria-current` attribute.
	@inlinable public static func current(_ current: consuming ARIA.Current?) -> Attribute<Tag>? {
		guard let current, current != .false else { return nil }
		return .init(name: "aria-current", value: current)
	}

	/// Creates an `aria-describedby` attribute.
	@inlinable public static func described(by id: consuming HTML.Identifier) -> Attribute<Tag> {
		.init(name: "aria-describedby", value: id)
	}

	/// Creates an `aria-describedby` attribute.
	@inlinable public static func described(by ids: consuming [HTML.Identifier]) -> Attribute<Tag> {
		.init(name: "aria-describedby", values: ids, separator: " ")
	}

	/// Creates an `aria-describedby` attribute.
	@inlinable public static func described(by ids: HTML.Identifier...) -> Attribute<Tag> {
		.init(name: "aria-describedby", values: ids, separator: " ")
	}

	/// Creates an `aria-describedby` attribute if value is not `nil`.
	@inlinable public static func described(by id: consuming HTML.Identifier?) -> Attribute<Tag>? {
		guard let id else { return nil }
		return .aria.described(by: id)
	}

	/// Creates an `aria-disabled="true"` attribute.
	@inlinable public static var disabled: Attribute<Tag> {
		.init(name: "aria-disabled", value: true)
	}

	/// Creates an `aria-errormessage` attribute.
	@inlinable public static func errorMessage(_ id: consuming HTML.Identifier) -> Attribute<Tag> {
		.init(name: "aria-errormessage", value: id)
	}

	/// Creates an `aria-haspopup` attribute.
	@inlinable public static func hasPopup(_ haspopup: consuming ARIA.HasPopup) -> Attribute<Tag> {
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
	@inlinable public static func invalid(_ invalid: consuming ARIA.Invalid) -> Attribute<Tag> {
		.init(name: "aria-invalid", value: invalid)
	}

	/// Creates an `aria-keyshortcuts` attribute.
	///
	/// The keys of a shortcut are joined with `+`, e.g. `Control+S`.
	@inlinable public static func keyShortcuts(_ shortcuts: String...) -> Attribute<Tag> {
		.init(name: "aria-keyshortcuts", value: shortcuts.joined(separator: " "))
	}

	/// Creates an `aria-label` attribute.
	@inlinable public static func label(_ label: consuming String) -> Attribute<Tag> {
		.init(name: "aria-label", value: label)
	}

	/// Creates an `aria-description` attribute.
	@inlinable public static func description(_ description: consuming String) -> Attribute<Tag> {
		.init(name: "aria-description", value: description)
	}

	/// Creates an `aria-placeholder` attribute.
	@inlinable public static func placeholder(_ placeholder: consuming String) -> Attribute<Tag> {
		.init(name: "aria-placeholder", value: placeholder)
	}

	/// Creates an `aria-roledescription` attribute.
	@inlinable public static func roleDescription(_ description: consuming String) -> Attribute<Tag> {
		.init(name: "aria-roledescription", value: description)
	}

	/// Creates an `aria-valuetext` attribute.
	@inlinable public static func valueText(_ text: consuming String) -> Attribute<Tag> {
		.init(name: "aria-valuetext", value: text)
	}

	/// Creates an `aria-valuenow` attribute.
	@inlinable public static func valueNow(_ value: consuming Int) -> Attribute<Tag> {
		.init(name: "aria-valuenow", value: value)
	}

	/// Creates an `aria-valuenow` attribute.
	@inlinable public static func valueNow(_ value: consuming Double) -> Attribute<Tag> {
		.init(name: "aria-valuenow", value: value)
	}

	/// Creates an `aria-valuemin` attribute.
	@inlinable public static func valueMin(_ value: consuming Int) -> Attribute<Tag> {
		.init(name: "aria-valuemin", value: value)
	}

	/// Creates an `aria-valuemin` attribute.
	@inlinable public static func valueMin(_ value: consuming Double) -> Attribute<Tag> {
		.init(name: "aria-valuemin", value: value)
	}

	/// Creates an `aria-valuemax` attribute.
	@inlinable public static func valueMax(_ value: consuming Int) -> Attribute<Tag> {
		.init(name: "aria-valuemax", value: value)
	}

	/// Creates an `aria-valuemax` attribute.
	@inlinable public static func valueMax(_ value: consuming Double) -> Attribute<Tag> {
		.init(name: "aria-valuemax", value: value)
	}

	/// Creates an `aria-labelledby` attribute.
	@inlinable public static func labelled(by id: consuming HTML.Identifier) -> Attribute<Tag> {
		.init(name: "aria-labelledby", value: id)
	}

	/// Creates an `aria-labelledby` attribute.
	@inlinable public static func labelled(by ids: consuming [HTML.Identifier]) -> Attribute<Tag> {
		.init(name: "aria-labelledby", values: ids, separator: " ")
	}

	/// Creates an `aria-labelledby` attribute.
	@inlinable public static func labelled(by ids: HTML.Identifier...) -> Attribute<Tag> {
		.init(name: "aria-labelledby", values: ids, separator: " ")
	}

	/// Creates an `aria-live` attribute.
	@inlinable public static func live(_ live: consuming ARIA.Live) -> Attribute<Tag> {
		.init(name: "aria-live", value: live)
	}

	/// Creates an `aria-owns` attribute.
	@inlinable public static func owns(_ id: consuming HTML.Identifier) -> Attribute<Tag> {
		.init(name: "aria-owns", value: id)
	}

	/// Creates an `aria-owns` attribute.
	@inlinable public static func owns(_ ids: consuming [HTML.Identifier]) -> Attribute<Tag> {
		.init(name: "aria-owns", values: ids, separator: " ")
	}

	/// Creates an `aria-owns` attribute.
	@inlinable public static func owns(_ ids: HTML.Identifier...) -> Attribute<Tag> {
		.init(name: "aria-owns", values: ids, separator: " ")
	}

	/// Creates an `aria-relevant` attribute.
	@inlinable public static func relevant(_ changes: ARIA.Relevant...) -> Attribute<Tag> {
		.init(name: "aria-relevant", values: changes, separator: " ")
	}
}

// MARK: -

extension Attribute.aria {

	/// Creates an `aria-checked` attribute.
	@inlinable public static func checked(_ checked: consuming ARIA.Checked) -> Attribute<Tag> {
		.init(name: "aria-checked", value: checked)
	}

	/// Creates an `aria-expanded` attribute.
	@inlinable public static func expanded(_ expanded: consuming Bool) -> Attribute<Tag> {
		.init(name: "aria-expanded", value: expanded)
	}

	/// Creates an `aria-level` attribute.
	@inlinable public static func level(_ level: consuming Int) -> Attribute<Tag> {
		.init(name: "aria-level", value: level)
	}

	/// Creates an `aria-modal="true"` attribute.
	@inlinable public static var modal: Attribute<Tag> {
		.init(name: "aria-modal", value: true)
	}

	/// Creates an `aria-orientation` attribute.
	@inlinable public static func orientation(_ orientation: consuming ARIA.Orientation) -> Attribute<Tag> {
		.init(name: "aria-orientation", value: orientation)
	}

	/// Creates an `aria-posinset` attribute.
	@inlinable public static func posInSet(_ position: consuming Int) -> Attribute<Tag> {
		.init(name: "aria-posinset", value: position)
	}

	/// Creates an `aria-pressed` attribute.
	@inlinable public static func pressed(_ pressed: consuming ARIA.Pressed) -> Attribute<Tag> {
		.init(name: "aria-pressed", value: pressed)
	}

	/// Creates an `aria-readonly="true"` attribute.
	@inlinable public static var readonly: Attribute<Tag> {
		.init(name: "aria-readonly", value: true)
	}

	/// Creates an `aria-required="true"` attribute.
	@inlinable public static var required: Attribute<Tag> {
		.init(name: "aria-required", value: true)
	}

	/// Creates an `aria-selected` attribute.
	///
	/// `false` is rendered too, because it means that the element can be selected.
	/// Leave the attribute out for elements that can't be selected.
	@inlinable public static func selected(_ selected: consuming Bool) -> Attribute<Tag> {
		.init(name: "aria-selected", value: selected)
	}

	/// Creates an `aria-setsize` attribute.
	///
	/// `-1` means that the size is unknown.
	@inlinable public static func setSize(_ size: consuming Int) -> Attribute<Tag> {
		.init(name: "aria-setsize", value: size)
	}

	/// Creates an `aria-sort` attribute.
	@inlinable public static func sort(_ sort: consuming ARIA.Sort) -> Attribute<Tag> {
		.init(name: "aria-sort", value: sort)
	}
}
