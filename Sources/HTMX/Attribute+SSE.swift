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

	/// Creates an `sse-connect` attribute.
	@inlinable public static func connect(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-sse:connect", value: url)
	}

	/// Creates an `sse-close` attribute.
	@inlinable public static func close(_ name: consuming String) -> Attribute<Tag> {
		.init(name: "hx-sse:close", value: name)
	}
}

// MARK: -

extension HTMX.Trigger {

	/// Creates a `sse` event trigger.
	///
	/// htmx dispatches the event on the element with `hx-sse:connect`, and it bubbles up from there.
	/// An element inside of it doesn't receive the event and needs `from`,
	/// e.g. `.sse("foo").from("#events")`.
	@inlinable public static func sse(_ name: consuming String) -> Self {
		.init(rawValue: name)
	}
}
