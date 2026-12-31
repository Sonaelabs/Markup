//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

/// A node representing the doctype of an HTML document.
public struct Doctype: HTML.Node {

	/// Creates a new doctype node.
	@inlinable public init() {}

	/// Renders the doctype using the given renderer.
	///
	/// - Parameter renderer: A renderer used for rendering.
	@inlinable public consuming func render(using renderer: inout some Renderer) {
		renderer.append(raw: "<!DOCTYPE html>")
	}
}
