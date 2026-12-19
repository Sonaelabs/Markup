//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

@testable import Markup

struct RecordingRenderer: Renderer {

	enum Event: Equatable {
		case comment(String)
		case raw(String)
		case text(String)
		case localized(LocalizedText)
		case start(String, attributes: [RecordedAttribute] = [], terminator: String? = nil)
		case end(String)
	}

	var events: [Event] = []

	mutating func append(comment: consuming StaticString) {
		events.append(.comment("\(comment)"))
	}

	mutating func append(raw: consuming String) {
		events.append(.raw(raw))
	}

	mutating func append(text: consuming String) {
		events.append(.text(text))
	}

	mutating func append(localized text: consuming LocalizedText) {
		events.append(.localized(text))
	}

	mutating func append<Tag: TagDefinition>(start tag: Tag.Type, attributes: consuming [Attribute<Tag>], terminator: StaticString?) {
		let recordedAttributes = attributes.map { RecordedAttribute($0.name, .init($0.value)) }
		let recordedTerminator = terminator.map(\.description)
		events.append(.start(tag.name.description, attributes: recordedAttributes, terminator: recordedTerminator))
	}

	mutating func append<Tag: TagDefinition>(end tag: Tag.Type) {
		events.append(.end(tag.name.description))
	}
}

// MARK: -

/// An attribute as received by `RecordingRenderer`, independent of its tag.
struct RecordedAttribute: Equatable {

	/// A tag-independent copy of `Attribute.Value`.
	enum Value: Equatable, ExpressibleByStringLiteral {
		case empty
		case text(String)
		case localized(LocalizedText)

		init(stringLiteral value: String) {
			self = .text(value)
		}

		init<Tag>(_ value: Attribute<Tag>.Value) {
			switch value {
				case .empty: self = .empty
				case .text(let text): self = .text(text)
				case .localized(let text): self = .localized(text)
			}
		}
	}

	let name: String
	let value: Value

	init(_ name: String, _ value: Value = .empty) {
		self.name = name
		self.value = value
	}
}
