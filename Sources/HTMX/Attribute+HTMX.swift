//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

public enum HTMX {}

// MARK: -

extension Attribute where Tag: HTML.Tag {

	/// A namespace for HTMX attributes.
	public enum hx {}
}

// MARK: - Requests

extension Attribute.hx {

	/// Creates an `hx-get` attribute.
	@inlinable public static func get(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-get", value: url)
	}

	/// Creates an `hx-post` attribute.
	@inlinable public static func post(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-post", value: url)
	}

	/// Creates an `hx-put` attribute.
	@inlinable public static func put(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-put", value: url)
	}

	/// Creates an `hx-patch` attribute.
	@inlinable public static func patch(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-patch", value: url)
	}

	/// Creates an `hx-delete` attribute.
	@inlinable public static func delete(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-delete", value: url)
	}

	/// Creates an `hx-query` attribute.
	@inlinable public static func query(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-query", value: url)
	}
}

// MARK: - Request Control

extension Attribute.hx {

	/// Creates an `hx-trigger` attribute.
	@inlinable public static func trigger(_ value: consuming HTMX.Trigger) -> Attribute<Tag> {
		.init(name: "hx-trigger", value: value)
	}

	/// Creates an `hx-trigger` attribute.
	@inlinable public static func trigger(_ values: HTMX.Trigger...) -> Attribute<Tag> {
		.init(name: "hx-trigger", values: values, separator: ", ")
	}

	/// Creates an `hx-swap` attribute.
	@inlinable public static func swap(_ style: consuming HTMX.Swap) -> Attribute<Tag> {
		.init(name: "hx-swap", value: style)
	}

	/// Creates an `hx-target` attribute.
	@inlinable public static func target(_ selector: consuming HTMX.ElementSelector) -> Attribute<Tag> {
		.init(name: "hx-target", value: selector)
	}

	/// Creates an `hx-select` attribute.
	@inlinable public static func select(_ selector: consuming String) -> Attribute<Tag> {
		.init(name: "hx-select", value: selector)
	}

	/// Creates an `hx-swap-oob` attribute.
	@inlinable public static func swapOOB(_ selector: consuming HTMX.SwapOOB) -> Attribute<Tag> {
		.init(name: "hx-swap-oob", value: selector)
	}

	/// Creates an `hx-select-oob` attribute.
	///
	/// A selector must not contain a comma or a colon. htmx splits the value there and has no way to quote it.
	@inlinable public static func selectOOB(_ elements: HTMX.SelectOOB...) -> Attribute<Tag> {
		.init(name: "hx-select-oob", values: elements, separator: ",")
	}

	/// Creates an `hx-confirm` attribute.
	@inlinable public static func confirm(_ message: consuming String) -> Attribute<Tag> {
		.init(name: "hx-confirm", value: message)
	}
}

// MARK: - Data

extension Attribute.hx {

	/// Creates an `hx-vals` attribute.
	@inlinable public static func vals(_ json: consuming HTMX.Vals) -> Attribute<Tag> {
		.init(name: "hx-vals", value: json.rawValue)
	}

	/// Creates an `hx-include` attribute.
	@inlinable public static func include(_ value: consuming HTMX.ElementSelector) -> Attribute<Tag> {
		.init(name: "hx-include", value: value)
	}

	/// Creates an `hx-include` attribute.
	@inlinable public static func include(_ values: HTMX.ElementSelector...) -> Attribute<Tag> {
		.init(name: "hx-include", values: values, separator: ", ")
	}

	/// Creates an `hx-headers` attribute.
	@inlinable public static func headers(_ headers: KeyValuePairs<String, String>) -> Attribute<Tag> {
		let pairs = headers.map { (key: $0.key, value: HTMX.JSON.string($0.value)) }
		return .init(name: "hx-headers", value: HTMX.JSON.object(pairs).encoded)
	}

	/// Creates an `hx-encoding` attribute.
	@inlinable public static func encoding(_ type: consuming HTML.EncType) -> Attribute<Tag> {
		.init(name: "hx-encoding", value: type)
	}
}

// MARK: - History

extension Attribute.hx {

	/// Creates an `hx-push-url` attribute.
	@inlinable public static func pushURL(_ enable: consuming Bool) -> Attribute<Tag> {
		.init(name: "hx-push-url", value: enable)
	}

	/// Creates an `hx-push-url` attribute.
	@inlinable public static func pushURL(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-push-url", value: url)
	}

	/// Creates an `hx-replace-url` attribute.
	@inlinable public static func replaceURL(_ enable: consuming Bool) -> Attribute<Tag> {
		.init(name: "hx-replace-url", value: enable)
	}

	/// Creates an `hx-replace-url` attribute.
	@inlinable public static func replaceURL(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-replace-url", value: url)
	}

	/// Creates an `hx-history-elt` attribute.
	@inlinable public static var historyElt: Attribute<Tag> {
		.init(name: "hx-history-elt")
	}
}

// MARK: - Enhancements

extension Attribute.hx {

	/// Creates an `hx-boost` attribute.
	@inlinable public static func boost(_ enable: consuming Bool) -> Attribute<Tag> {
		.init(name: "hx-boost", value: enable)
	}

	/// Creates an `hx-boost` attribute, which boosts the element and changes how the response is swapped.
	///
	/// - Parameters:
	///   - swap: How to swap the response, overriding `hx-swap`.
	///   - target: The element to swap, overriding `hx-target`.
	///   - select: The part of the response to swap, overriding `hx-select`.
	@inlinable public static func boost(swap: HTMX.Swap? = nil, target: HTMX.ElementSelector? = nil, select: String? = nil) -> Attribute<Tag> {
		var options: [String] = []

		if let swap {
			options.append(.option("swap", swap.rawValue))
		}

		if let target {
			options.append(.option("target", target.rawValue))
		}

		if let select {
			options.append(.option("select", select))
		}

		let value = options.isEmpty ? "true" : options.joined(separator: " ")
		return .init(name: "hx-boost", value: value)
	}

	/// Creates an `hx-preload` attribute, which starts the `GET` request on `mousedown` or `touchstart`.
	///
	/// Without triggers, the element needs `hx-get` or has to be a boosted link.
	///
	/// Needs the htmx extension `hx-preload.js`.
	@inlinable public static var preload: Attribute<Tag> {
		.init(name: "hx-preload")
	}

	/// Creates an `hx-preload` attribute, which starts the `GET` request on the events of the triggers.
	///
	/// Only the event name and `timeout` of a trigger are used, and `timeout` applies to all triggers.
	/// `load`, `revealed`, `intersect` and `every` don't work here, because htmx only handles them for `hx-trigger`.
	///
	/// Needs the htmx extension `hx-preload.js`.
	///
	/// - Parameter triggers: The events that start the request.
	@inlinable public static func preload(_ triggers: HTMX.Trigger...) -> Attribute<Tag> {
		.init(name: "hx-preload", values: triggers, separator: ", ")
	}

	/// Creates an `hx-pending` attribute, which shows placeholder content while a request is running.
	///
	/// Needs the htmx extension `hx-pending.js`.
	///
	/// - Parameter selector: A CSS selector for the element, e.g. a `template`, whose content is shown.
	///   Extended selectors such as `closest` and `find` aren't supported.
	@inlinable public static func pending(_ selector: consuming String) -> Attribute<Tag> {
		.init(name: "hx-pending", value: selector)
	}
}

// MARK: - Misc

extension Attribute.hx {

	/// Creates an `hx-indicator` attribute.
	@inlinable public static func indicator(_ value: consuming HTMX.ElementSelector) -> Attribute<Tag> {
		.init(name: "hx-indicator", value: value)
	}

	/// Creates an `hx-indicator` attribute.
	@inlinable public static func indicator(_ values: HTMX.ElementSelector...) -> Attribute<Tag> {
		.init(name: "hx-indicator", values: values, separator: ", ")
	}

	/// Creates an `hx-status:...` attribute, which changes how a response with a matching status is swapped.
	///
	/// - Parameters:
	///   - status: The status, or range of statuses, to match.
	///   - options: What to change for a matching response.
	@inlinable public static func status(_ status: HTMX.Status, _ options: HTMX.StatusOption...) -> Attribute<Tag> {
		.init(name: "hx-status:\(status.rawValue)", values: options, separator: " ")
	}

	/// Creates an `hx-sync` attribute.
	@inlinable public static func sync(_ selector: consuming HTMX.ElementSelector) -> Attribute<Tag> {
		.init(name: "hx-sync", value: selector)
	}

	/// Creates an `hx-sync` attribute.
	@inlinable public static func sync(_ selector: consuming HTMX.ElementSelector, _ strategy: consuming HTMX.SyncStrategy) -> Attribute<Tag> {
		let modification = selector.rawValue + ":\(strategy.rawValue)"
		return .init(name: "hx-sync", value: modification)
	}

	/// Creates an `hx-sync` attribute, which synchronizes the requests of the element itself.
	@inlinable public static func sync(_ strategy: consuming HTMX.SyncStrategy) -> Attribute<Tag> {
		.init(name: "hx-sync", value: strategy)
	}

	/// Creates an `hx-validate` attribute.
	@inlinable public static func validate(_ enable: consuming Bool) -> Attribute<Tag> {
		.init(name: "hx-validate", value: enable)
	}

	/// Creates an `hx-disable` attribute.
	@inlinable public static func disable(_ selector: consuming HTMX.ElementSelector) -> Attribute<Tag> {
		.init(name: "hx-disable", value: selector)
	}

	/// Creates an `hx-ignore` attribute.
	@inlinable public static var ignore: Attribute<Tag> {
		.init(name: "hx-ignore")
	}

	/// Creates an `hx-preserve` attribute.
	@inlinable public static var preserve: Attribute<Tag> {
		.init(name: "hx-preserve")
	}

	/// Creates an `hx-morph-skip` attribute.
	@inlinable public static var morphSkip: Attribute<Tag> {
		.init(name: "hx-morph-skip")
	}

	/// Creates an `hx-morph-skip-children` attribute.
	@inlinable public static var morphSkipChildren: Attribute<Tag> {
		.init(name: "hx-morph-skip-children")
	}

	/// Creates an `hx-action` attribute.
	@inlinable public static func action(_ url: consuming String) -> Attribute<Tag> {
		.init(name: "hx-action", value: url)
	}

	/// Creates an `hx-method` attribute.
	@inlinable public static func method(_ method: consuming HTMX.Method) -> Attribute<Tag> {
		.init(name: "hx-method", value: method)
	}

	/// Creates an `hx-config` attribute, which changes the request settings of a single element.
	///
	/// There is no option for `mode`, because htmx always resets it to `htmx.config.mode` for security reasons.
	///
	/// - Parameter options: The settings to change.
	@inlinable public static func config(_ options: HTMX.ConfigOption...) -> Attribute<Tag> {
		.init(name: "hx-config", values: options, separator: " ")
	}
}
