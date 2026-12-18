//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct ForEachTests {

	@Test func buildEmpty() async throws {
		let test = ForEach([String](), build: Text.init)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test func buildSingleItem() async throws {
		let test = ForEach(["single"], build: Text.init)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("single"),
		])
	}

	@Test func buildMultiItem() async throws {
		let test = ForEach(["X", "Y", "Z"], build: Text.init)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("X"),
			.text("Y"),
			.text("Z"),
		])
	}

	// MARK: - Builder Closure

	@Test func buildMultipleChildrenPerItem() async throws {
		let test = ForEach(["X", "Y"]) { name in
			Comment("item")
			Text(name)
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.comment("item"),
			.text("X"),
			.comment("item"),
			.text("Y"),
		])
	}

	@Test func buildConditionalContentPerItem() async throws {
		let test = ForEach([1, 2, 3]) { number in
			if number.isMultiple(of: 2) {
				Text("even")
			} else {
				Raw("odd")
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.raw("odd"),
			.text("even"),
			.raw("odd"),
		])
	}

	@Test func buildStringLiteralPerItem() async throws {
		let test = ForEach(["X", "Y"]) { _ in
			"item"
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("item"),
			.text("item"),
		])
	}

	// MARK: - Sequences

	@Test func buildFromRange() async throws {
		let test = ForEach(0..<3) { index in
			Text("\(index)")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("0"),
			.text("1"),
			.text("2"),
		])
	}

	@Test func buildFromStride() async throws {
		let test = ForEach(stride(from: 0, to: 6, by: 2)) { index in
			Text("\(index)")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("0"),
			.text("2"),
			.text("4"),
		])
	}

	@Test func buildFromLazySequence() async throws {
		let source = [1, 2, 3].lazy.map { $0 * 10 }

		let test = ForEach(source) { value in
			Text("\(value)")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("10"),
			.text("20"),
			.text("30"),
		])
	}

	// MARK: - Composition

	@Test func buildNested() async throws {
		let test = ForEach(["A", "B"]) { letter in
			ForEach([1, 2]) { number in
				Text("\(letter)\(number)")
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("A1"),
			.text("A2"),
			.text("B1"),
			.text("B2"),
		])
	}

	@Test func buildInsideElement() async throws {
		let test = foo {
			ForEach(["X", "Y"]) { name in
				bar { Text(name) }
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.start("bar"),
			.text("X"),
			.end("bar"),
			.start("bar"),
			.text("Y"),
			.end("bar"),
			.end("foo"),
		])
	}

	@Test func buildEmptyInsideElement() async throws {
		let test = foo {
			ForEach([String]()) { name in
				bar { Text(name) }
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.end("foo"),
		])
	}
}
