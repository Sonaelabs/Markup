//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
import Markup

struct ComponentTests {

	@Test func renderSingleComponent() async throws {
		var recorder = RecordingRenderer()

		let test = FooItem(name: "foo")
		let compound = Compound(test)
		compound.render(using: &recorder)

		#expect(recorder.events == [
			.comment("Hello"),
			.text("foo"),
		])
	}

	@Test func renderNestedComponents() async throws {
		var recorder = RecordingRenderer()

		let test = FooList(names: ["foo", "bar", "baz"])
		let compound = Compound(test)
		compound.render(using: &recorder)

		#expect(recorder.events == [
			.comment("Hello"),
			.text("foo"),
			.comment("Hello"),
			.text("bar"),
			.comment("Hello"),
			.text("baz"),
		])
	}

	@Test func renderEmptyComponent() async throws {
		var recorder = RecordingRenderer()

		let test = Compound(EmptyComponent())
		test.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test(arguments: [true, false])
	func renderConditionalComponent(condition: Bool) async throws {
		var recorder = RecordingRenderer()

		let test = Compound(ConditionalComponent(condition: condition))
		test.render(using: &recorder)

		let expected: [RecordingRenderer.Event] = condition
			? [.start("bar"), .end("bar")]
			: [.text("fallback")]

		#expect(recorder.events == expected)
	}

	@Test func renderComponentBetweenSiblings() async throws {
		var recorder = RecordingRenderer()

		let test = foo {
			Comment("before")
			FooItem(name: "foo")
			Comment("after")
		}
		test.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.comment("before"),
			.comment("Hello"),
			.text("foo"),
			.comment("after"),
			.end("foo"),
		])
	}

	@Test func renderContainerComponent() async throws {
		var recorder = RecordingRenderer()

		let test = Container {
			FooItem(name: "foo")
			Text("bar")
		}
		let compound = Compound(test)
		compound.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.comment("Hello"),
			.text("foo"),
			.text("bar"),
			.end("foo"),
		])
	}

	@Test func renderNestedContainerComponents() async throws {
		var recorder = RecordingRenderer()

		let test = Container {
			Container {
				Text("inner")
			}
		}
		let compound = Compound(test)
		compound.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.start("foo"),
			.text("inner"),
			.end("foo"),
			.end("foo"),
		])
	}
}

// MARK: -

struct FooList: Component {
	let names: [String]

	var content: some Node {
		ForEach(names) { name in
			FooItem(name: name)
		}
	}
}

struct FooItem: Component {
	let name: String

	var content: some Node {
		Comment("Hello")
		Text(name)
	}
}

struct EmptyComponent: Component {
	@ContentBuilder var content: some Node {}
}

struct ConditionalComponent: Component {
	let condition: Bool

	var content: some Node {
		if condition {
			bar {}
		} else {
			Text("fallback")
		}
	}
}

struct Container<Children: Node>: Component {
	let children: Children

	init(@ContentBuilder children: () -> Children) {
		self.children = children()
	}

	var content: some Node {
		foo {
			children
		}
	}
}
