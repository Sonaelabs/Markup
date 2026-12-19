//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

@testable import Markup
import Testing

struct AttributeTests {

	private typealias FooAttribute = Attribute<Tags.foo>

	private enum Fruit: String {
		case apple
		case banana = "ripe-banana"
	}

	// MARK: - Initializers

	@Test func initWithNameAndValue() async throws {
		let test = FooAttribute(name: "id", value: "foo")

		#expect(test.name == "id")
		#expect(test.value == "foo")
	}

	@Test func initWithEmptyValue() async throws {
		let test = FooAttribute(name: "title", value: "")

		#expect(test.name == "title")
		#expect(test.value == "")
	}

	@Test func initWithNameOnly() async throws {
		let test = FooAttribute(name: "hidden")

		#expect(test.name == "hidden")
		#expect(test.value == .empty)
	}

	@Test func initWithRawValue() async throws {
		let apple = FooAttribute(name: "fruit", value: Fruit.apple)
		let banana = FooAttribute(name: "fruit", value: Fruit.banana)

		#expect(apple.value == "apple")
		#expect(banana.value == "ripe-banana")
	}

	@Test func initWithRawValues() async throws {
		let empty = FooAttribute(name: "fruits", values: [Fruit](), separator: " ")
		let single = FooAttribute(name: "fruits", values: [Fruit.apple], separator: " ")
		let multiple = FooAttribute(name: "fruits", values: [Fruit.apple, .banana, .apple], separator: " ")
		let custom = FooAttribute(name: "fruits", values: [Fruit.apple, .banana], separator: ", ")

		#expect(empty.value == "")
		#expect(single.value == "apple")
		#expect(multiple.value == "apple ripe-banana apple")
		#expect(custom.value == "apple, ripe-banana")
	}

	@Test func initWithLosslessStringConvertible() async throws {
		#expect(FooAttribute(name: "tabindex", value: 0).value == "0")
		#expect(FooAttribute(name: "tabindex", value: 42).value == "42")
		#expect(FooAttribute(name: "tabindex", value: -1).value == "-1")
		#expect(FooAttribute(name: "draggable", value: true).value == "true")
		#expect(FooAttribute(name: "draggable", value: false).value == "false")
		#expect(FooAttribute(name: "step", value: 1.5).value == "1.5")
		#expect(FooAttribute(name: "key", value: Character("k")).value == "k")
	}

	@Test func initWithLocalizedText() async throws {
		let text = LocalizedText(key: "people.remove", arguments: ["Alex"])
		let test = FooAttribute(name: "aria-label", value: text)

		#expect(test.name == "aria-label")
		#expect(test.value == .localized(text))
	}

	// MARK: - Values

	@Test func valueFromStringLiteral() async throws {
		let value: FooAttribute.Value = "foo"

		#expect(value == .text("foo"))
	}

	@Test func emptyIsNotAnEmptyString() async throws {
		#expect(FooAttribute.Value.empty != .text(""))
		#expect(FooAttribute(name: "hidden").value == .empty)
		#expect(FooAttribute(name: "title", value: "").value == .text(""))
	}

	@Test func localizedIsNotText() async throws {
		let localized = FooAttribute.Value.localized(LocalizedText(key: "foo"))

		#expect(localized != .text("foo"))
	}

	// MARK: - Conditions

	@Test func whenTrueKeepsAttribute() async throws {
		let attribute = FooAttribute(name: "id", value: "foo")
		let test = attribute.when(true)

		#expect(test == attribute)
	}

	@Test func whenFalseDropsAttribute() async throws {
		let attribute = FooAttribute(name: "id", value: "foo")
		let test = attribute.when(false)

		#expect(test == nil)
	}

	// MARK: - Equality

	@Test func equality() async throws {
		#expect(FooAttribute(name: "id", value: "foo") == FooAttribute(name: "id", value: "foo"))
		#expect(FooAttribute(name: "hidden") == FooAttribute(name: "hidden"))

		#expect(FooAttribute(name: "id", value: "foo") != FooAttribute(name: "id", value: "bar"))
		#expect(FooAttribute(name: "id", value: "foo") != FooAttribute(name: "title", value: "foo"))
		#expect(FooAttribute(name: "hidden") != FooAttribute(name: "hidden", value: ""))

		let text = LocalizedText(key: "foo")
		#expect(FooAttribute(name: "title", value: text) == FooAttribute(name: "title", value: text))
		#expect(FooAttribute(name: "title", value: text) != FooAttribute(name: "title", value: "foo"))
		#expect(FooAttribute(name: "title", value: text) != FooAttribute(name: "title", value: LocalizedText(key: "bar")))
	}
}
