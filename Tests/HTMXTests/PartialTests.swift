//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import HTMX
import Testing

struct PartialTests {

	@Test func `Two partials next to each other`() {
		let html = build {
			Partial(target: "#count", swap: .innerHTML) { "3" }
			Partial(target: "#messages", swap: .beforeEnd) {
				li { "New message" }
			}
		}
		#expect(html.write() == ##"<hx-partial hx-target="#count" hx-swap="innerHTML">3</hx-partial><hx-partial hx-target="#messages" hx-swap="beforeend"><li>New message</li></hx-partial>"##)
	}

	@Test func `Partial without a swap style`() {
		let html = build {
			Partial(target: "#count") { "3" }
		}
		#expect(html.write() == ##"<hx-partial hx-target="#count">3</hx-partial>"##)
	}

	private func build<Content: HTML.Node>(@ContentBuilder _ content: () -> Content) -> Content {
		content()
	}
}
