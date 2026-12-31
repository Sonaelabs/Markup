//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct LoadingAttributeTests {

	@Test func renderLoading() {
		expect(iframe(.loading(.lazy)) {}, #"<iframe loading="lazy"></iframe>"#)
		expect(img(.loading(.lazy)), #"<img loading="lazy">"#)

		expect(img(.loading(.eager)), #"<img loading="eager">"#)
	}

	@Test func renderDecoding() {
		expect(img(.decoding(.async)), #"<img decoding="async">"#)
		expect(img(.decoding(.sync)), #"<img decoding="sync">"#)
		expect(img(.decoding(.auto)), #"<img decoding="auto">"#)
	}

	@Test func renderFetchPriority() {
		expect(img(.fetchPriority(.high)), #"<img fetchpriority="high">"#)
		expect(link(.fetchPriority(.high)), #"<link fetchpriority="high">"#)
		expect(script(.fetchPriority(.high)), #"<script fetchpriority="high"></script>"#)

		expect(img(.fetchPriority(.low)), #"<img fetchpriority="low">"#)
		expect(img(.fetchPriority(.auto)), #"<img fetchpriority="auto">"#)
	}

	@Test func renderReferrerPolicy() {
		expect(a(.referrerPolicy(.noReferrer)) {}, #"<a referrerpolicy="no-referrer"></a>"#)
		expect(area(.referrerPolicy(.noReferrer)), #"<area referrerpolicy="no-referrer">"#)
		expect(iframe(.referrerPolicy(.noReferrer)) {}, #"<iframe referrerpolicy="no-referrer"></iframe>"#)
		expect(img(.referrerPolicy(.noReferrer)), #"<img referrerpolicy="no-referrer">"#)
		expect(link(.referrerPolicy(.noReferrer)), #"<link referrerpolicy="no-referrer">"#)
		expect(script(.referrerPolicy(.noReferrer)), #"<script referrerpolicy="no-referrer"></script>"#)

		expect(img(.referrerPolicy(.noReferrerWhenDowngrade)), #"<img referrerpolicy="no-referrer-when-downgrade">"#)
		expect(img(.referrerPolicy(.sameOrigin)), #"<img referrerpolicy="same-origin">"#)
		expect(img(.referrerPolicy(.origin)), #"<img referrerpolicy="origin">"#)
		expect(img(.referrerPolicy(.strictOrigin)), #"<img referrerpolicy="strict-origin">"#)
		expect(img(.referrerPolicy(.originWhenCrossOrigin)), #"<img referrerpolicy="origin-when-cross-origin">"#)
		expect(img(.referrerPolicy(.strictOriginWhenCrossOrigin)), #"<img referrerpolicy="strict-origin-when-cross-origin">"#)
		expect(img(.referrerPolicy(.unsafeURL)), #"<img referrerpolicy="unsafe-url">"#)
	}

	@Test func renderLoadingExamples() {
		expect(img(.src("/room.jpg"), .alt("Room A"), .loading(.lazy), .decoding(.async)), #"<img src="/room.jpg" alt="Room A" loading="lazy" decoding="async">"#)
		expect(link(.rel(.stylesheet), .href("/style.css"), .fetchPriority(.high)), #"<link rel="stylesheet" href="/style.css" fetchpriority="high">"#)
		expect(a(.href("https://example.com"), .referrerPolicy(.noReferrer)) { "Example" }, #"<a href="https://example.com" referrerpolicy="no-referrer">Example</a>"#)
	}
}
