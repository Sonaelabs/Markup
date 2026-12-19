//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
@testable import Markup

struct LocalizedTextTests {

	// MARK: - Value

	@Test func initWithoutArguments() {
		let text = LocalizedText(key: "login.title")

		#expect(text.key == "login.title")
		#expect(text.arguments.isEmpty)
	}

	@Test func initWithArguments() {
		let text = LocalizedText(key: "booking.moved", arguments: [.string("Mixing"), .integer(2)])

		#expect(text.arguments == [.string("Mixing"), .integer(2)])
	}

	@Test func argumentsFromLiterals() {
		let text = LocalizedText(key: "people.remove", arguments: ["Alex", 3])

		#expect(text.arguments == [.string("Alex"), .integer(3)])
	}

	@Test func argumentFromStringLiteral() {
		let argument: LocalizedText.Argument = "Alex"

		#expect(argument == .string("Alex"))
	}

	@Test func argumentFromIntegerLiteral() {
		let argument: LocalizedText.Argument = 42

		#expect(argument == .integer(42))
	}

	@Test func equalWhenKeyAndArgumentsMatch() {
		let first = LocalizedText(key: "k", arguments: ["a", 1])
		let second = LocalizedText(key: "k", arguments: ["a", 1])

		#expect(first == second)
		#expect(first.hashValue == second.hashValue)
	}

	@Test func differentKeysOrArgumentsAreNotEqual() {
		let texts: Set<LocalizedText> = [
			LocalizedText(key: "k"),
			LocalizedText(key: "other"),
			LocalizedText(key: "k", arguments: ["a"]),
			LocalizedText(key: "k", arguments: [1]),
			LocalizedText(key: "k", arguments: ["1"]),
			LocalizedText(key: "k", arguments: ["a", 1]),
			LocalizedText(key: "k", arguments: [1, "a"]),
		]

		#expect(texts.count == 7)
	}

	@Test func isSendable() {
		let text: any Sendable = Fixtures.localizedText

		#expect(text is LocalizedText)
	}

	// MARK: - Rendering

	@Test func rendersAsLocalizedEvent() {
		var recorder = RecordingRenderer()

		Fixtures.localizedText.render(using: &recorder)

		#expect(recorder.events == [
			.localized(LocalizedText(key: "test", arguments: ["a", 1])),
		])
	}

	@Test func rendersInsideElements() {
		var recorder = RecordingRenderer()

		let node = foo {
			Fixtures.localizedText
			"plain"
		}
		node.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.localized(Fixtures.localizedText),
			.text("plain"),
			.end("foo"),
		])
	}

	@Test func rendersOptionalSome() {
		var recorder = RecordingRenderer()

		let node: LocalizedText? = Fixtures.localizedText
		node.render(using: &recorder)

		#expect(recorder.events == [
			.localized(Fixtures.localizedText),
		])
	}

	@Test func rendersOptionalNone() {
		var recorder = RecordingRenderer()

		let node: LocalizedText? = nil
		node.render(using: &recorder)

		#expect(recorder.events.isEmpty)
	}

	@Test func rendersArray() {
		var recorder = RecordingRenderer()

		let node = [LocalizedText(key: "a"), LocalizedText(key: "b")]
		node.render(using: &recorder)

		#expect(recorder.events == [
			.localized(LocalizedText(key: "a")),
			.localized(LocalizedText(key: "b")),
		])
	}

	@Test func rendersConditionally() {
		var recorder = RecordingRenderer()
		let isSignedIn = false

		let node = foo {
			if isSignedIn {
				LocalizedText(key: "logout")
			} else {
				LocalizedText(key: "login")
			}
		}
		node.render(using: &recorder)

		#expect(recorder.events == [
			.start("foo"),
			.localized(LocalizedText(key: "login")),
			.end("foo"),
		])
	}

	// MARK: - Default renderer behaviour

	@Test("Renderers without localization support stop in debug builds")
	func defaultImplementationAsserts() async {
		await #expect(processExitsWith: .failure) {
			var renderer = TextOnlyRenderer()
			LocalizedText(key: "missing").render(using: &renderer)
		}
	}
}

// MARK: -

/// A renderer that relies on the default `append(localized:)`.
private struct TextOnlyRenderer: Renderer {

	var output = ""

	mutating func append(comment: consuming StaticString) {}

	mutating func append(raw: consuming String) {
		output += raw
	}

	mutating func append(text: consuming String) {
		output += text
	}

	mutating func append<Tag: TagDefinition>(start tag: Tag.Type, attributes: consuming [Attribute<Tag>], terminator: StaticString?) {}

	mutating func append<Tag: TagDefinition>(end tag: Tag.Type) {}
}
