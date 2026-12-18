//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct FragmentTests {

	@Test func buildEmpty() async throws {
		let test = Fragment()

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test func buildSingleChild() async throws {
		let test = Fragment(
			Fixtures.text,
		)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
		])
	}

	@Test func buildDoubleChild() async throws {
		let test = Fragment(
			Fixtures.text,
			Fixtures.raw,
		)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
			.raw("test"),
		])
	}

	@Test func buildMultiChild() async throws {
		let test = Fragment(
			Fixtures.text,
			Fixtures.raw,
			Fixtures.text,
			Fixtures.raw,
			Fixtures.text,
			Fixtures.raw,
		)
		
		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
			.raw("test"),
			.text("test"),
			.raw("test"),
			.text("test"),
			.raw("test"),
		])
	}

	@Test func buildNestedFragments() async throws {
		let test = Fragment(
			Fragment(
				Fixtures.text,
				Fixtures.raw,
			),
			Fixtures.comment,
			Fragment(
				Fragment(
					Fixtures.text,
				),
			),
		)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
			.raw("test"),
			.comment("test"),
			.text("test"),
		])
	}

	@Test func buildWithOptionalAndEmptyChildren() async throws {
		let missing: Text? = nil
		let present: Raw? = Fixtures.raw

		let test = Fragment(
			missing,
			Empty(),
			present,
			Fixtures.empty,
		)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.raw("test"),
		])
	}

	@Test func buildWithElements() async throws {
		let test = Fragment(
			Fixtures.singleElement,
			Fixtures.voidElement,
			Fixtures.nestedElement,
		)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("bar"),
			.end("bar"),
			.start("baz"),
			.start("foo"),
			.start("bar"),
			.end("bar"),
			.end("foo"),
		])
	}
}
