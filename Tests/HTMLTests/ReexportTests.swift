//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

/// Uses `Node` with `HTML` as the only import of the package.
struct ReexportTests {

	@Test func renderComponentWithNodeContent() {
		var renderer = HTMLRenderer<[UInt8]>(reservingCapacity: 0)

		let badge = Badge()
		badge.content.render(using: &renderer)

		#expect(renderer.read() == "<span>New</span>")
	}
}

// MARK: -

private struct Badge: Component {
	var content: some Node { span { "New" } }
}
