//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import OpenGraph
import Testing

struct OpenGraphTests {

	// MARK: - Properties

	@Test func renderBasicProperties() {
		expect(meta(.og.title), #"<meta property="og:title">"#)
		expect(meta(.og.type), #"<meta property="og:type">"#)
		expect(meta(.og.url), #"<meta property="og:url">"#)
		expect(meta(.og.description), #"<meta property="og:description">"#)
		expect(meta(.og.siteName), #"<meta property="og:site_name">"#)
		expect(meta(.og.locale), #"<meta property="og:locale">"#)
		expect(meta(.og.localeAlternate), #"<meta property="og:locale:alternate">"#)
		expect(meta(.og.determiner), #"<meta property="og:determiner">"#)
	}

	@Test func renderImageProperties() {
		expect(meta(.og.image), #"<meta property="og:image">"#)
		expect(meta(.og.imageSecureURL), #"<meta property="og:image:secure_url">"#)
		expect(meta(.og.imageType), #"<meta property="og:image:type">"#)
		expect(meta(.og.imageWidth), #"<meta property="og:image:width">"#)
		expect(meta(.og.imageHeight), #"<meta property="og:image:height">"#)
		expect(meta(.og.imageAlt), #"<meta property="og:image:alt">"#)
	}

	// MARK: - Values

	@Test func renderObjectTypes() {
		expect(meta(.og.type, .content(.website)), #"<meta property="og:type" content="website">"#)
		expect(meta(.og.type, .content(.article)), #"<meta property="og:type" content="article">"#)
		expect(meta(.og.type, .content(.book)), #"<meta property="og:type" content="book">"#)
		expect(meta(.og.type, .content(.profile)), #"<meta property="og:type" content="profile">"#)
		expect(meta(.og.type, .content(.song)), #"<meta property="og:type" content="music.song">"#)
		expect(meta(.og.type, .content(.album)), #"<meta property="og:type" content="music.album">"#)
		expect(meta(.og.type, .content(.playlist)), #"<meta property="og:type" content="music.playlist">"#)
		expect(meta(.og.type, .content(.radioStation)), #"<meta property="og:type" content="music.radio_station">"#)
		expect(meta(.og.type, .content(.movie)), #"<meta property="og:type" content="video.movie">"#)
		expect(meta(.og.type, .content(.episode)), #"<meta property="og:type" content="video.episode">"#)
		expect(meta(.og.type, .content(.tvShow)), #"<meta property="og:type" content="video.tv_show">"#)
		expect(meta(.og.type, .content(.video)), #"<meta property="og:type" content="video.other">"#)
		expect(meta(.og.type, .content("example:recipe")), #"<meta property="og:type" content="example:recipe">"#)
	}

	@Test func renderDeterminers() {
		expect(meta(.og.determiner, .content(.a)), #"<meta property="og:determiner" content="a">"#)
		expect(meta(.og.determiner, .content(.an)), #"<meta property="og:determiner" content="an">"#)
		expect(meta(.og.determiner, .content(.the)), #"<meta property="og:determiner" content="the">"#)
		expect(meta(.og.determiner, .content(.none)), #"<meta property="og:determiner" content="">"#)
		expect(meta(.og.determiner, .content(.auto)), #"<meta property="og:determiner" content="auto">"#)
	}

	// MARK: - Examples

	@Test func renderExample() {
		expect(meta(.og.title, .content("Contact")), #"<meta property="og:title" content="Contact">"#)
		expect(meta(.og.type, .content(.website)), #"<meta property="og:type" content="website">"#)
		expect(meta(.og.image, .content("https://example.com/cover.png")), #"<meta property="og:image" content="https://example.com/cover.png">"#)
		expect(meta(.og.imageAlt, .content("The studio")), #"<meta property="og:image:alt" content="The studio">"#)
	}
}

// MARK: -

/// Expects the node to render exactly the given HTML.
private func expect(_ html: some HTML.Node, _ result: String, sourceLocation: SourceLocation = #_sourceLocation) {
	#expect(html.write() == result, sourceLocation: sourceLocation)
}
