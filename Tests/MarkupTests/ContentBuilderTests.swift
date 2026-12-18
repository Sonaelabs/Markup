//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct ContentBuilderTests {

	@Test func buildEmptyBlock() async throws {
		let test = build {}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Empty.self)
		#expect(recorder.events.isEmpty)
	}

	@Test func buildSingleChild() async throws {
		let test = build {
			Fixtures.raw
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Raw.self)
		#expect(recorder.events == [
			.raw("test"),
		])
	}

	@Test func buildSingleElement() async throws {
		let test = build {
			bar {}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == TestElement<Tags.bar, Empty>.self)
		#expect(recorder.events == [
			.start("bar"),
			.end("bar"),
		])
	}

	@Test func buildMultipleChildren() async throws {
		let test = build {
			Fixtures.text
			Fixtures.raw
			Comment("test")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Fragment<Text, Raw, Markup.Comment>.self)
		#expect(recorder.events == [
			.text("test"),
			.raw("test"),
			.comment("test"),
		])
	}

	// MARK: - Expressions

	@Test func buildStringLiteral() async throws {
		let test = build {
			"a & <b>"
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Text.self)
		#expect(recorder.events == [
			.text("a & <b>"),
		])
	}

	@Test func buildStringVariable() async throws {
		let value = "dynamic"

		let test = build {
			value
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Text.self)
		#expect(recorder.events == [
			.text("dynamic"),
		])
	}

	@Test func buildComponent() async throws {
		let test = build {
			FooItem(name: "foo")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Compound<FooItem.Content>.self)
		#expect(recorder.events == [
			.comment("Hello"),
			.text("foo"),
		])
	}

	@Test func buildMixedExpressions() async throws {
		let test = build {
			"text"
			bar {}
			FooItem(name: "foo")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Fragment<Text, TestElement<Tags.bar, Empty>, Compound<FooItem.Content>>.self)
		#expect(recorder.events == [
			.text("text"),
			.start("bar"),
			.end("bar"),
			.comment("Hello"),
			.text("foo"),
		])
	}

	// MARK: - Control Flow

	@Test(arguments: [true, false])
	func buildOptional(condition: Bool) async throws {
		let test = build {
			if condition {
				Fixtures.text
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Text?.self)
		#expect(recorder.events == (condition ? [.text("test")] : []))
	}

	@Test(arguments: [true, false])
	func buildEither(condition: Bool) async throws {
		let test = build {
			if condition {
				Fixtures.text
			} else {
				Fixtures.raw
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(type(of: test) == Conditional<Text, Raw>.self)
		#expect(recorder.events == (condition ? [.text("test")] : [.raw("test")]))
	}

	@Test(arguments: [0, 1, 3])
	func buildArray(count: Int) async throws {
		let test = build {
			for index in 0..<count {
				Text("\(index)")
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		let expected = (0..<count).map { RecordingRenderer.Event.text("\($0)") }

		#expect(type(of: test) == [Text].self)
		#expect(recorder.events == expected)
	}

	// MARK: - Helpers

	private func build<Content: Node>(@ContentBuilder _ content: () -> Content) -> Content {
		content()
	}
}
