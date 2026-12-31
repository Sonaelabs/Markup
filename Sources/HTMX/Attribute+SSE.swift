//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

extension Attribute where Tag: HTML.Tag {

	/// A namespace for HTMX SSE attributes.
	public enum sse {}
}

// MARK: -

extension Attribute.sse {

	/// Creates an `hx-sse:connect` attribute.
	///
	/// Named messages are dispatched as events on this element and bubble up from there.
	/// Elements inside of it don't receive them and need `from`,
	/// e.g. `.event("foo").from("#events")`.
	@inlinable public static func connect(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-sse:connect", value: url)
	}

	/// Creates an `hx-sse:close` attribute.
	@inlinable public static func close(_ name: consuming String) -> Attribute<Tag> {
		.init(name: "hx-sse:close", value: name)
	}
}
