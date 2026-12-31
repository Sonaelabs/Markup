//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

extension HTMX {
	public enum Partial: HTML.Tag { public static let name: StaticString = "hx-partial" }
}

// MARK: -

/// An `<hx-partial>` element, which updates one region of the page. A response can contain several of them.
///
/// The element needs an `hx-target` attribute or an `id`. Without either, htmx ignores it.
/// With only an `id`, the element on the page with the same `id` is the target.
public typealias partial<Content: HTML.Node> = HTML.Element<HTMX.Partial, Content>
