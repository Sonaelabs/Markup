//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct LinkAttributeTests {

	@Test func renderHref() {
		expect(a(.href("/bookings")) {}, #"<a href="/bookings"></a>"#)
		expect(a(.href("/rooms?view=week&sort=asc")) {}, #"<a href="/rooms?view=week&amp;sort=asc"></a>"#)
		expect(area(.href("/map")), #"<area href="/map">"#)
		expect(base(.href("https://sonae.app/")), #"<base href="https://sonae.app/">"#)
		expect(link(.href("/styles.css")), #"<link href="/styles.css">"#)
	}

	@Test func renderHrefLang() {
		expect(a(.hrefLang("de")) {}, #"<a hreflang="de"></a>"#)
		expect(area(.hrefLang("en-AU")), #"<area hreflang="en-AU">"#)
		expect(link(.hrefLang("ja")), #"<link hreflang="ja">"#)
	}

	@Test func renderTarget() {
		expect(a(.target(._blank)) {}, #"<a target="_blank"></a>"#)
		expect(a(.target(._parent)) {}, #"<a target="_parent"></a>"#)
		expect(a(.target(._self)) {}, #"<a target="_self"></a>"#)
		expect(a(.target(._top)) {}, #"<a target="_top"></a>"#)

		expect(area(.target(._blank)), #"<area target="_blank">"#)
		expect(base(.target(._top)), #"<base target="_top">"#)
		expect(form(.target(._self)) {}, #"<form target="_self"></form>"#)
	}

	@Test func renderDownload() {
		expect(a(.download(nil)) {}, "<a download></a>")
		expect(a(.download("")) {}, "<a download></a>")
		expect(a(.download("invoice.pdf")) {}, #"<a download="invoice.pdf"></a>"#)
		expect(area(.download("map.png")), #"<area download="map.png">"#)
	}

	@Test func renderMedia() {
		expect(a(.media("print")) {}, #"<a media="print"></a>"#)
		expect(area(.media("screen")), #"<area media="screen">"#)
		expect(link(.media("(prefers-color-scheme: dark)")), #"<link media="(prefers-color-scheme: dark)">"#)
		expect(meta(.name("theme-color"), .content("#111111"), .media("(prefers-color-scheme: dark)")), ##"<meta name="theme-color" content="#111111" media="(prefers-color-scheme: dark)">"##)
		expect(source(.media("(min-width: 800px)")), #"<source media="(min-width: 800px)">"#)
		expect(style(.media("print")) { Raw("") }, #"<style media="print"></style>"#)
	}

	@Test func renderType() {
		expect(a(.type("application/pdf")) {}, #"<a type="application/pdf"></a>"#)
		expect(embed(.type("video/mp4")), #"<embed type="video/mp4">"#)
		expect(link(.type("text/css")), #"<link type="text/css">"#)
		expect(object(.type("image/svg+xml")) {}, #"<object type="image/svg+xml"></object>"#)
		expect(script(.type("module")), #"<script type="module"></script>"#)
		expect(source(.type("image/webp")), #"<source type="image/webp">"#)
	}

	@Test func renderHyperlinkRelationship() {
		expect(a(.rel(.alternate)) {}, #"<a rel="alternate"></a>"#)
		expect(a(.rel(.author)) {}, #"<a rel="author"></a>"#)
		expect(a(.rel(.bookmark)) {}, #"<a rel="bookmark"></a>"#)
		expect(a(.rel(.tag)) {}, #"<a rel="tag"></a>"#)
		expect(a(.rel(.external)) {}, #"<a rel="external"></a>"#)
		expect(a(.rel(.nofollow)) {}, #"<a rel="nofollow"></a>"#)
		expect(a(.rel(.noopener)) {}, #"<a rel="noopener"></a>"#)
		expect(a(.rel(.opener)) {}, #"<a rel="opener"></a>"#)
		expect(a(.rel(.noreferrer)) {}, #"<a rel="noreferrer"></a>"#)
		expect(a(.rel(.prefetch)) {}, #"<a rel="prefetch"></a>"#)
		expect(a(.rel(.help)) {}, #"<a rel="help"></a>"#)
		expect(a(.rel(.next)) {}, #"<a rel="next"></a>"#)
		expect(a(.rel(.prev)) {}, #"<a rel="prev"></a>"#)
		expect(a(.rel(.search)) {}, #"<a rel="search"></a>"#)
		expect(a(.rel(.license)) {}, #"<a rel="license"></a>"#)
		expect(a(.rel(.privacyPolicy)) {}, #"<a rel="privacy-policy"></a>"#)
		expect(a(.rel(.termsOfService)) {}, #"<a rel="terms-of-service"></a>"#)
	}

	@Test func renderAreaAttributes() {
		expect(area(.rel(.nofollow)), #"<area rel="nofollow">"#)
		expect(area(.shape(.default)), #"<area shape="default">"#)
		expect(area(.shape(.rect)), #"<area shape="rect">"#)
		expect(area(.shape(.circle)), #"<area shape="circle">"#)
		expect(area(.shape(.poly)), #"<area shape="poly">"#)
	}

	@Test func renderAreaCoordinates() {
		expect(area(.shape(.rect), .coords(.rect(left: 0, top: 0, right: 82, bottom: 126))), #"<area shape="rect" coords="0,0,82,126">"#)
		expect(area(.shape(.circle), .coords(.circle(x: 90, y: 58, radius: 3))), #"<area shape="circle" coords="90,58,3">"#)
		expect(area(.coords(.circle(x: -5, y: 0, radius: 0))), #"<area coords="-5,0,0">"#)
		expect(area(.shape(.poly), .coords(.poly((0, 0), (40, 0), (20, 30)))), #"<area shape="poly" coords="0,0,40,0,20,30">"#)
		expect(area(.coords(.poly([(x: 0, y: 0), (x: 40, y: 0), (x: 20, y: 30)]))), #"<area coords="0,0,40,0,20,30">"#)
	}

	@Test func renderLinkRelationship() {
		expect(link(.rel(.stylesheet)), #"<link rel="stylesheet">"#)
		expect(link(.rel(.icon)), #"<link rel="icon">"#)
		expect(link(.rel(.canonical)), #"<link rel="canonical">"#)
		expect(link(.rel(.manifest)), #"<link rel="manifest">"#)
		expect(link(.rel(.preconnect)), #"<link rel="preconnect">"#)
		expect(link(.rel(.dnsPrefetch)), #"<link rel="dns-prefetch">"#)
		expect(link(.rel(.preload)), #"<link rel="preload">"#)
		expect(link(.rel(.modulepreload)), #"<link rel="modulepreload">"#)
		expect(link(.rel(.pingback)), #"<link rel="pingback">"#)
		expect(link(.rel(.alternate)), #"<link rel="alternate">"#)
		expect(link(.rel(.author)), #"<link rel="author">"#)
		expect(link(.rel(.prefetch)), #"<link rel="prefetch">"#)
		expect(link(.rel(.help)), #"<link rel="help">"#)
		expect(link(.rel(.next)), #"<link rel="next">"#)
		expect(link(.rel(.prev)), #"<link rel="prev">"#)
		expect(link(.rel(.search)), #"<link rel="search">"#)
		expect(link(.rel(.license)), #"<link rel="license">"#)
		expect(link(.rel(.privacyPolicy)), #"<link rel="privacy-policy">"#)
		expect(link(.rel(.termsOfService)), #"<link rel="terms-of-service">"#)
	}

	@Test func renderMultipleRelationships() {
		expect(a(.rel(.noopener, .noreferrer)) {}, #"<a rel="noopener noreferrer"></a>"#)
		expect(a(.rel([.noreferrer, .noopener])) {}, #"<a rel="noreferrer noopener"></a>"#)
		expect(area(.rel(.nofollow, .external)), #"<area rel="nofollow external">"#)
		expect(area(.rel([.external, .nofollow])), #"<area rel="external nofollow">"#)
		expect(link(.rel(.alternate, .stylesheet)), #"<link rel="alternate stylesheet">"#)
		expect(link(.rel([.stylesheet, .alternate])), #"<link rel="stylesheet alternate">"#)
	}

	@Test func renderExternalLink() {
		expect(a(.href("https://example.com"), .target(._blank), .rel(.noopener)) { "Example" }, #"<a href="https://example.com" target="_blank" rel="noopener">Example</a>"#)
	}
}
