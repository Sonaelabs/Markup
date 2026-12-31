//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

/// A component that updates one region of the page. A response can contain several of them.
///
/// It renders an `<hx-partial>` element. htmx inserts its content into the target.
public struct Partial<Children: HTML.Node>: Component {

	@usableFromInline enum Tag: HTML.Tag {
		@usableFromInline static var name: StaticString { "hx-partial" }
	}

	@usableFromInline typealias Element = HTML.Element<Tag, Children>

	@usableFromInline let element: Element

	/// Creates a partial for the given target.
	///
	/// - Parameters:
	///   - target: The element on the page to update.
	///   - swap: How the content is inserted. Without it, htmx uses its default, which is `innerHTML` unless configured otherwise.
	///   - build: The closure that builds the content.
	@inlinable public init(target: HTMX.ElementSelector, swap: HTMX.Swap? = nil, @ContentBuilder build: () -> Children) {
		self.element = Element(.hx.target(target), swap.map { .hx.swap($0) }, build: build)
	}

	@inlinable public var content: some HTML.Node {
		element
	}
}
