//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct ConditionalNodeTests {

	@Test func streamFirst() async throws {
		let test = Conditional<Raw, Empty>.first(Fixtures.raw)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.raw("test"),
		])
	}

	@Test func streamSecond() async throws {
		let test = Conditional<Empty, Text>.second(Fixtures.text)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
		])
	}

	// MARK: - Builder

	@Test func streamIfTrue() async throws {
		let test = foo {
			if true { Fixtures.text }
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.text("test"),
			.end("foo"),
		])
	}

	@Test func streamIfFalse() async throws {
		let test = foo {
			if false { Fixtures.text }
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.end("foo"),
		])
	}

	@Test func streamIfTrueElse() async throws {
		let test = foo {
			if true {
				Fixtures.text
			} else {
				Fixtures.raw
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.text("test"),
			.end("foo"),
		])
	}

	@Test func streamIfFalseElse() async throws {
		let test = foo {
			if false {
				Fixtures.text
			} else {
				Fixtures.raw
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.raw("test"),
			.end("foo"),
		])
	}

	@Test(arguments: [
		(0, RecordingRenderer.Event.text("test")),
		(1, RecordingRenderer.Event.raw("test")),
		(2, RecordingRenderer.Event.comment("test")),
	])
	func streamIfElseIfElse(value: Int, expected: RecordingRenderer.Event) async throws {
		let test = foo {
			if value == 0 {
				Fixtures.text
			} else if value == 1 {
				Fixtures.raw
			} else {
				Comment("test")
			}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			expected,
			.end("foo"),
		])
	}

	@Test(arguments: [true, false])
	func streamIfElseWithEmptyBranch(condition: Bool) async throws {
		let test = foo {
			if condition {
				Fixtures.text
			} else {}
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		let expected: [RecordingRenderer.Event] = condition
			? [.start("foo"), .text("test"), .end("foo")]
			: [.start("foo"), .end("foo")]

		#expect(recorder.events == expected)
	}

	@Test(arguments: [true, false])
	func streamConditionalBetweenSiblings(condition: Bool) async throws {
		let test = foo {
			Comment("before")
			if condition {
				bar {}
			} else {
				Fixtures.raw
			}
			Comment("after")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		let branch: [RecordingRenderer.Event] = condition
			? [.start("bar"), .end("bar")]
			: [.raw("test")]

		#expect(recorder.events == [.start("foo"), .comment("before")] + branch + [.comment("after"), .end("foo")])
	}
}
