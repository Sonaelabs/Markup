//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Sitemap
import Testing

/// Uses `write()` with `Sitemap` as the only import of the package. Don't import `HTML` in this target.
struct SitemapTests {

	@Test func renderPages() {
		let addresses = ["https://example.com/en/", "https://example.com/search?a=1&b=2"]
		let sitemap = Sitemap(addresses.map { Sitemap.Page($0) })

		#expect(sitemap.write() == #"<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"><url><loc>https://example.com/en/</loc></url><url><loc>https://example.com/search?a=1&amp;b=2</loc></url></urlset>"#)
	}

	@Test func acceptsMaximumNumberOfPages() {
		let page = Sitemap.Page("https://example.com/")
		let result = Sitemap(Array(repeating: page, count: 50_000)).write()

		#expect(result.hasSuffix("</url></urlset>"))
	}

	#if DEBUG
	@Test func rejectsTooManyPages() async throws {
		let result = await #expect(processExitsWith: .failure, observing: [\.standardErrorContent]) {
			let page = Sitemap.Page("https://example.com/")
			_ = Sitemap(Array(repeating: page, count: 50_001))
		}

		let message = String(decoding: try #require(result).standardErrorContent, as: UTF8.self)

		#expect(message.contains("A sitemap must not have more than 50000 pages: 50001"))
	}
	#endif
}
