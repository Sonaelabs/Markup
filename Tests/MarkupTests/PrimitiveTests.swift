//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct PrimitiveTests {

	private typealias FooAttribute = Attribute<Tags.foo>
	private typealias BazAttribute = Attribute<Tags.baz>

	// MARK: - Nodes

	@Test func renderComment() async throws {
		var recorder = RecordingRenderer()

		Fixtures.comment.render(using: &recorder)

		#expect(recorder.events == [
			.comment("test"),
		])
	}

	@Test func renderRaw() async throws {
		var recorder = RecordingRenderer()

		Fixtures.raw.render(using: &recorder)

		#expect(recorder.events == [
			.raw("test"),
		])
	}

	@Test func renderText() async throws {
		var recorder = RecordingRenderer()

		Fixtures.text.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
		])
	}

	// MARK: - Elements

	@Test func buildSingleElement() async throws {
		var recorder = RecordingRenderer()

		Fixtures.singleElement.render(using: &recorder)

		#expect(recorder.events == [
			.start("bar"),
			.end("bar"),
		])
	}

	@Test func buildNestedElement() async throws {
		var recorder = RecordingRenderer()

		Fixtures.nestedElement.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.start("bar"),
			.end("bar"),
			.end("foo"),
		])
	}

	@Test func buildElementWithPrimitives() async throws {
		let test = foo {
			Comment("comment")
			Raw("raw")
			Text("text")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.comment("comment"),
			.raw("raw"),
			.text("text"),
			.end("foo"),
		])
	}

	@Test func buildElementWithAttributes() async throws {
		let test = foo(
			FooAttribute(name: "id", value: "x"),
			FooAttribute(name: "hidden"),
			FooAttribute(name: "skipped").when(false),
			FooAttribute(name: "title", value: "y").when(true),
		) {}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo", attributes: [
				RecordedAttribute("id", "x"),
				RecordedAttribute("hidden"),
				RecordedAttribute("title", "y"),
			]),
			.end("foo"),
		])
	}

	// MARK: - Void Elements

	@Test func buildVoidElement() async throws {
		var recorder = RecordingRenderer()

		Fixtures.voidElement.render(using: &recorder)

		#expect(recorder.events == [
			.start("baz"),
		])
	}

	@Test func buildVoidElementWithAttributesAndTerminator() async throws {
		let test = baz(
			BazAttribute(name: "id", value: "x"),
			BazAttribute(name: "hidden"),
			terminator: " /",
		)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("baz", attributes: [
				RecordedAttribute("id", "x"),
				RecordedAttribute("hidden"),
			], terminator: " /"),
		])
	}
}
