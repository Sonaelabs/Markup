//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import SVG
import Testing

/// Uses `Node` with `SVG` as the only import of the package.
struct ReexportTests {

	@Test func renderComponentWithNodeContent() {
		let node: any Node = Badge().content
		let badge = node as? any SVG.Node

		#expect(badge?.write() == "<g>New</g>")
	}
}

// MARK: -

private struct Badge: Component {
	var content: some Node { g { "New" } }
}
