//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct EmptyNodeTests {

	@Test func streamEmptyReturnsNothing() async throws {
		let test = Empty()
		var recorder = RecordingRenderer()

		test.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test func streamEmptyFixtureReturnsNothing() async throws {
		var recorder = RecordingRenderer()

		Fixtures.empty.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test func streamElementWithEmptyContent() async throws {
		var recorder = RecordingRenderer()

		Fixtures.singleElement.render(using: &recorder)

		#expect(recorder.events == [
			.start("bar"),
			.end("bar"),
		])
	}

	@Test func streamElementWithExplicitEmpty() async throws {
		let test = foo {
			Empty()
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.end("foo"),
		])
	}

	@Test func streamEmptyBetweenSiblings() async throws {
		let test = Fragment(
			Fixtures.text,
			Empty(),
			Fixtures.raw,
			Empty(),
		)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
			.raw("test"),
		])
	}
}
