//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct MediaAttributeTests {

	@Test func renderAlt() {
		expect(area(.alt("Room A")), #"<area alt="Room A">"#)
		expect(img(.alt("Logo")), #"<img alt="Logo">"#)
		expect(input(.alt("Submit")), #"<input alt="Submit">"#)
		expect(img(.alt("")), #"<img alt="">"#)
	}

	@Test func renderSrc() {
		expect(audio(.src("a.mp3")) {}, #"<audio src="a.mp3"></audio>"#)
		expect(embed(.src("a.pdf")), #"<embed src="a.pdf">"#)
		expect(iframe(.src("/embed")) {}, #"<iframe src="/embed"></iframe>"#)
		expect(img(.src("a.png")), #"<img src="a.png">"#)
		expect(input(.src("button.png")), #"<input src="button.png">"#)
		expect(script(.src("/app.js")), #"<script src="/app.js"></script>"#)
		expect(source(.src("a.webm")), #"<source src="a.webm">"#)
		expect(track(.src("a.vtt")), #"<track src="a.vtt">"#)
		expect(video(.src("a.mp4")) {}, #"<video src="a.mp4"></video>"#)
	}

	@Test func renderSrcSetAndSizes() {
		expect(img(.srcSet("a.png 1x, a@2x.png 2x")), #"<img srcset="a.png 1x, a@2x.png 2x">"#)
		expect(source(.srcSet("a.webp")), #"<source srcset="a.webp">"#)

		expect(img(.sizes("100vw")), #"<img sizes="100vw">"#)
		expect(link(.sizes("32x32")), #"<link sizes="32x32">"#)
		expect(source(.sizes("(min-width: 800px) 50vw, 100vw")), #"<source sizes="(min-width: 800px) 50vw, 100vw">"#)
	}

	@Test func renderSizing() {
		expect(canvas(.width(100), .height(50)) {}, #"<canvas width="100" height="50"></canvas>"#)
		expect(embed(.width(100), .height(50)), #"<embed width="100" height="50">"#)
		expect(iframe(.width(100), .height(50)) {}, #"<iframe width="100" height="50"></iframe>"#)
		expect(img(.width(100), .height(50)), #"<img width="100" height="50">"#)
		expect(input(.width(100), .height(50)), #"<input width="100" height="50">"#)
		expect(object(.width(100), .height(50)) {}, #"<object width="100" height="50"></object>"#)
		expect(video(.width(100), .height(50)) {}, #"<video width="100" height="50"></video>"#)
	}

	@Test func renderCrossOrigin() {
		expect(audio(.crossOrigin) {}, "<audio crossorigin></audio>")
		expect(img(.crossOrigin), "<img crossorigin>")
		expect(link(.crossOrigin), "<link crossorigin>")
		expect(script(.crossOrigin), "<script crossorigin></script>")
		expect(video(.crossOrigin) {}, "<video crossorigin></video>")

		expect(img(.crossOrigin(.anonymous)), #"<img crossorigin="anonymous">"#)
		expect(img(.crossOrigin(.useCredentials)), #"<img crossorigin="use-credentials">"#)
	}

	@Test func renderPlayback() {
		expect(audio(.autoplay, .controls, .loop, .muted) {}, "<audio autoplay controls loop muted></audio>")
		expect(video(.autoplay, .controls, .loop, .muted) {}, "<video autoplay controls loop muted></video>")

		expect(audio(.preload(.none)) {}, #"<audio preload="none"></audio>"#)
		expect(audio(.preload(.metadata)) {}, #"<audio preload="metadata"></audio>"#)
		expect(video(.preload(.auto)) {}, #"<video preload="auto"></video>"#)
	}

	@Test func renderVideoPoster() {
		expect(video(.poster("poster.jpg")) {}, #"<video poster="poster.jpg"></video>"#)
	}

	@Test func renderVideoPlaysInline() {
		expect(video(.src("/tour.mp4"), .playsInline) {}, #"<video src="/tour.mp4" playsinline></video>"#)
	}

	@Test func renderImageMaps() {
		expect(img(.isMap), "<img ismap>")
		expect(img(.useMap("#rooms")), "<img usemap=\"#rooms\">")
		expect(object(.useMap("#rooms")) {}, "<object usemap=\"#rooms\"></object>")
	}

	@Test func renderTrack() {
		expect(track(.default), "<track default>")
		expect(track(.srcLang("en")), #"<track srclang="en">"#)

		expect(track(.kind(.subtitles)), #"<track kind="subtitles">"#)
		expect(track(.kind(.captions)), #"<track kind="captions">"#)
		expect(track(.kind(.descriptions)), #"<track kind="descriptions">"#)
		expect(track(.kind(.chapters)), #"<track kind="chapters">"#)
		expect(track(.kind(.metadata)), #"<track kind="metadata">"#)
	}

	@Test func renderIframeAttributes() {
		expect(iframe(.allow("fullscreen; autoplay")) {}, #"<iframe allow="fullscreen; autoplay"></iframe>"#)
	}

	@Test func renderIframeSourceDocument() {
		expect(iframe(.srcDoc { p { "Hello" } }) {}, #"<iframe srcdoc="<p>Hello</p>"></iframe>"#)
		expect(iframe(.srcDoc { h1 { "A" }; p { "B" } }) {}, #"<iframe srcdoc="<h1>A</h1><p>B</p>"></iframe>"#)
		expect(iframe(.srcDoc {}) {}, #"<iframe srcdoc=""></iframe>"#)

		// Escaped twice: as text of the page, and as an attribute value.
		expect(iframe(.srcDoc { p(.class("x")) { "Hi & <b>" } }) {}, #"<iframe srcdoc="<p class=&quot;x&quot;>Hi &amp;amp; &amp;lt;b&amp;gt;</p>"></iframe>"#)
		expect(iframe(.srcDoc { p(.class(#"""#)) {} }) {}, #"<iframe srcdoc="<p class=&quot;&amp;quot;&quot;></p>"></iframe>"#)

		// Raw HTML is only escaped as an attribute value.
		expect(iframe(.srcDoc { Raw(#"<p class="x">Hi &amp; bye</p>"#) }) {}, #"<iframe srcdoc="<p class=&quot;x&quot;>Hi &amp;amp; bye</p>"></iframe>"#)
	}

	@Test func renderIframeSandbox() {
		expect(iframe(.sandbox()) {}, #"<iframe sandbox=""></iframe>"#)
		expect(iframe(.sandbox([])) {}, #"<iframe sandbox=""></iframe>"#)
		expect(iframe(.sandbox(.scripts, .forms)) {}, #"<iframe sandbox="allow-scripts allow-forms"></iframe>"#)
		expect(iframe(.sandbox([.scripts, .forms])) {}, #"<iframe sandbox="allow-scripts allow-forms"></iframe>"#)

		expect(iframe(.sandbox(.downloads)) {}, #"<iframe sandbox="allow-downloads"></iframe>"#)
		expect(iframe(.sandbox(.forms)) {}, #"<iframe sandbox="allow-forms"></iframe>"#)
		expect(iframe(.sandbox(.modals)) {}, #"<iframe sandbox="allow-modals"></iframe>"#)
		expect(iframe(.sandbox(.orientationLock)) {}, #"<iframe sandbox="allow-orientation-lock"></iframe>"#)
		expect(iframe(.sandbox(.pointerLock)) {}, #"<iframe sandbox="allow-pointer-lock"></iframe>"#)
		expect(iframe(.sandbox(.popups)) {}, #"<iframe sandbox="allow-popups"></iframe>"#)
		expect(iframe(.sandbox(.popupsToEscapeSandbox)) {}, #"<iframe sandbox="allow-popups-to-escape-sandbox"></iframe>"#)
		expect(iframe(.sandbox(.presentation)) {}, #"<iframe sandbox="allow-presentation"></iframe>"#)
		expect(iframe(.sandbox(.sameOrigin)) {}, #"<iframe sandbox="allow-same-origin"></iframe>"#)
		expect(iframe(.sandbox(.scripts)) {}, #"<iframe sandbox="allow-scripts"></iframe>"#)
		expect(iframe(.sandbox(.topNavigation)) {}, #"<iframe sandbox="allow-top-navigation"></iframe>"#)
		expect(iframe(.sandbox(.topNavigationByUserActivation)) {}, #"<iframe sandbox="allow-top-navigation-by-user-activation"></iframe>"#)
		expect(iframe(.sandbox(.topNavigationToCustomProtocols)) {}, #"<iframe sandbox="allow-top-navigation-to-custom-protocols"></iframe>"#)
	}

	@Test func renderObjectData() {
		expect(object(.data("diagram.svg"), .type("image/svg+xml")) {}, #"<object data="diagram.svg" type="image/svg+xml"></object>"#)
	}

	@Test func renderVideoWithSources() {
		let test = video(.controls, .poster("poster.jpg")) {
			source(.src("a.webm"), .type("video/webm"))
			source(.src("a.mp4"), .type("video/mp4"))
			track(.src("a.vtt"), .kind(.captions), .srcLang("en"), .label("English"), .default)
		}

		expect(test, #"<video controls poster="poster.jpg"><source src="a.webm" type="video/webm"><source src="a.mp4" type="video/mp4"><track src="a.vtt" kind="captions" srclang="en" label="English" default></video>"#)
	}
}
