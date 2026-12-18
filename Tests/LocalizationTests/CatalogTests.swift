//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Foundation
@testable import Localization
import Testing

struct CatalogTests {

	static let catalog: Catalog = {
		do {
			let data = try Fixture.data(for: "Test")
			return try JSONDecoder().decode(Catalog.self, from: data)
		} catch {
			fatalError("Test catalog failed to decode: \(error)")
		}
	}()

	private func localization(_ key: String, _ language: String) throws -> Catalog.Localization {
		let entry = try #require(Self.catalog.strings[key], "Missing key \(key)")
		return try #require(entry.localizations?[language], "Missing \(language) for \(key)")
	}

	// MARK: Fixture

	@Test func decodesFile() {
		#expect(Self.catalog.sourceLanguage == "en")
		#expect(Self.catalog.strings.count == 12)
	}

	@Test func decodesPlainString() throws {
		let german = try localization("login.title", "de")
		let template = try #require(german.plainTemplate)

		#expect(template.segments == [.literal("Willkommen zurück")])
	}

	@Test func decodesPositionalPlaceholders() throws {
		let german = try localization("booking.moved", "de")
		let template = try #require(german.plainTemplate)

		#expect(template.segments == [.string(position: 1), .literal(" nach "), .string(position: 2), .literal(" verschoben")])
	}

	@Test func decodesPercentSign() throws {
		let english = try localization("discount.percent", "en")
		let template = try #require(english.plainTemplate)

		#expect(template.segments == [.integer(position: nil), .literal("% off")])
	}

	@Test func decodesPluralVariants() throws {
		let polish = try localization("booking.list.count", "pl")
		let templates = try #require(polish.pluralTemplates)

		#expect(Set(templates.keys) == [.one, .few, .many, .other])
		#expect(templates[.few]?.segments == [.integer(position: nil), .literal(" rezerwacje")])
	}

	@Test func decodesExplicitZero() throws {
		let english = try localization("booking.list.count", "en")
		let templates = try #require(english.pluralTemplates)

		#expect(templates[.zero]?.segments == [.literal("No bookings")])
	}

	@Test func decodesSubstitutions() throws {
		let english = try localization("production.summary", "en")
		let substituted = try #require(english.substitutedTemplate)
		let rooms = try #require(substituted.substitutions["rooms"])

		#expect(substituted.template.segments.first == .substitution(name: "sessions", position: nil))
		#expect(rooms.argNum == 2)
		#expect(rooms.templates[.one]?.segments == [.argument, .literal(" room")])
	}

	@Test func emptyValueHasNoSegments() throws {
		let german = try localization("booking.new", "de")
		let template = try #require(german.plainTemplate)

		#expect(template.segments.isEmpty)
	}

	@Test func keyWithoutLocalizations() throws {
		let entry = try #require(Self.catalog.strings["app.name"])

		#expect(entry.localizations == nil)
	}

	@Test func missingLanguageIsAbsent() throws {
		let entry = try #require(Self.catalog.strings["login.submit"])

		#expect(entry.localizations?["pl"] == nil)
	}

	@Test func keyWithoutSourceLanguage() throws {
		let entry = try #require(Self.catalog.strings["Cancel"])

		#expect(entry.localizations?["en"] == nil)
		#expect(entry.localizations?["de"] != nil)
	}
}

// MARK: - Rejection

struct CatalogRejectionTests {

	private static let unit = #"{ "stringUnit": { "state": "translated", "value": "x" } }"#

	/// Wraps one localization (the JSON for `en` of key `k`) in a complete catalog.
	private func decode(localization: String, version: String = "1.0") throws -> Catalog {
		let json = #"{ "sourceLanguage": "en", "version": "\#(version)", "strings": { "k": { "localizations": { "en": \#(localization) } } } }"#
		return try JSONDecoder().decode(Catalog.self, from: Data(json.utf8))
	}

	@Test func acceptsMinimalCatalog() throws {
		let catalog = try decode(localization: Self.unit)
		let localization = try #require(catalog.strings["k"]?.localizations?["en"])

		#expect(localization.plainTemplate?.segments == [.literal("x")])
	}

	@Test("Rejects invalid localizations", arguments: [
		// Empty localization
		#"{}"#,
		// Two shapes at once
		#"{ "stringUnit": { "state": "translated", "value": "x" }, "variations": { "plural": { "other": \#(unit) } } }"#,
		// Plural without `other`
		#"{ "variations": { "plural": { "one": \#(unit) } } }"#,
		// Unknown plural category
		#"{ "variations": { "plural": { "fwe": \#(unit), "other": \#(unit) } } }"#,
		// Device variations
		#"{ "variations": { "device": { "other": \#(unit) } } }"#,
		// Unknown variation type
		#"{ "variations": { "gender": { "other": \#(unit) } } }"#,
		// Variant without stringUnit
		#"{ "variations": { "plural": { "other": {} } } }"#,
		// Unsupported placeholder
		#"{ "stringUnit": { "state": "translated", "value": "%d" } }"#,
		// Substitution argument 0
		#"{ "stringUnit": { "state": "translated", "value": "%#@n@" }, "substitutions": { "n": { "argNum": 0, "formatSpecifier": "lld", "variations": { "plural": { "other": \#(unit) } } } } }"#,
		// Substitution with another format specifier
		#"{ "stringUnit": { "state": "translated", "value": "%#@n@" }, "substitutions": { "n": { "argNum": 1, "formatSpecifier": "ld", "variations": { "plural": { "other": \#(unit) } } } } }"#,
	])
	func rejects(localization: String) {
		#expect(throws: DecodingError.self) {
			try decode(localization: localization)
		}
	}

	@Test func rejectsUnsupportedVersion() {
		#expect(throws: DecodingError.self) {
			try decode(localization: Self.unit, version: "2.0")
		}
	}

	@Test("Template errors name the key and language")
	func templateErrorPath() {
		do {
			_ = try decode(localization: #"{ "stringUnit": { "state": "translated", "value": "%d" } }"#)
			Issue.record("Expected a decoding error")
		} catch let DecodingError.dataCorrupted(context) {
			let path = context.codingPath.map(\.stringValue)
			#expect(path.contains("k"))
			#expect(path.contains("en"))
		} catch {
			Issue.record("Unexpected error: \(error)")
		}
	}
}

// MARK: - Support

extension Catalog.Localization {

	var plainTemplate: Template? {
		guard case .plain(let template) = self else { return nil }
		return template
	}

	var pluralTemplates: [Plural: Template]? {
		guard case .plural(let templates) = self else { return nil }
		return templates
	}

	var substitutedTemplate: (template: Template, substitutions: [String: Catalog.Substitution])? {
		guard case .substituted(let template, let substitutions) = self else { return nil }
		return (template, substitutions)
	}
}
