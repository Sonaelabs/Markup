//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct NodeConformanceTests {

	@Test func streamOptionalSome() async throws {
		let test: Text? = Fixtures.text

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("test"),
		])
	}

	@Test func streamOptionalNone() async throws {
		let test: Text? = nil

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test func streamOptionalElement() async throws {
		let test = Optional.some(Fixtures.nestedElement)

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.start("bar"),
			.end("bar"),
			.end("foo"),
		])
	}

	@Test func streamNestedOptional() async throws {
		let some: Text?? = .some(.some(Fixtures.text))
		let someNone: Text?? = .some(.none)
		let none: Text?? = .none

		var someRecorder = RecordingRenderer()
		some.render(using: &someRecorder)

		var someNoneRecorder = RecordingRenderer()
		someNone.render(using: &someNoneRecorder)

		var noneRecorder = RecordingRenderer()
		none.render(using: &noneRecorder)

		#expect(someRecorder.events == [.text("test")])
		#expect(someNoneRecorder.events.isEmpty)
		#expect(noneRecorder.events.isEmpty)
	}

	@Test func streamOptionalAsContent() async throws {
		let present: Text? = Text("present")
		let missing: Raw? = nil

		let test = foo {
			present
			missing
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.text("present"),
			.end("foo"),
		])
	}

	// MARK: - Array

	@Test func streamArrayEmpty() async throws {
		let test = [Text]()

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test func streamArraySingle() async throws {
		let test = [Text("single")]

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("single"),
		])
	}

	@Test func streamArrayMultiple() async throws {
		let test = [Text("X"), Text("Y"), Text("Z")]

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("X"),
			.text("Y"),
			.text("Z"),
		])
	}

	@Test func streamArrayOfOptionals() async throws {
		let test: [Text?] = [Text("X"), nil, Text("Z"), nil]

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("X"),
			.text("Z"),
		])
	}

	@Test func streamNestedArray() async throws {
		let test: [[Text]] = [[Text("A"), Text("B")], [], [Text("C")]]

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.text("A"),
			.text("B"),
			.text("C"),
		])
	}

	@Test func streamArrayOfElements() async throws {
		let test = [
			foo { Text("A") },
			foo { Text("B") },
		]

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.text("A"),
			.end("foo"),
			.start("foo"),
			.text("B"),
			.end("foo"),
		])
	}

	@Test func streamArrayAsContent() async throws {
		let items = [Text("A"), Text("B")]

		let test = foo {
			Comment("before")
			items
			Comment("after")
		}

		var recorder = RecordingRenderer()
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.comment("before"),
			.text("A"),
			.text("B"),
			.comment("after"),
			.end("foo"),
		])
	}
}
