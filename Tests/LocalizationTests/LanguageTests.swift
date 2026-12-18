//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Foundation
import Localization
import Testing

struct LanguageTests {

	// MARK: Definition

	@Test("Keeps the identifier exactly as given", arguments: ["en", "de", "pt-PT", "es-419", "zh-Hans", "zh-Hant"])
	func identifier(identifier: String) {
		let language = Language(identifier: identifier, pluralRule: .oneOther)

		#expect(language.identifier == identifier)
	}

	@Test("Uses the given plural rule")
	func pluralRule() {
		let language = Language(identifier: "ja", pluralRule: .onlyOther)

		#expect(language.pluralRule.category(for: 1) == .other)
	}

	@Test("Rejects an empty identifier")
	func rejectsEmpty() async {
		await #expect(processExitsWith: .failure) {
			_ = Language(identifier: "", pluralRule: .oneOther)
		}
	}

	@Test("Rejects underscore identifiers")
	func rejectsUnderscore() async {
		await #expect(processExitsWith: .failure) {
			_ = Language(identifier: "zh_Hant", pluralRule: .oneOther)
		}
	}

	// MARK: Foundation behaviour the library relies on (must hold on Linux too)

	@Test("The derived locale formats integers per language", arguments: [
		("en", "1,250"),
		("de", "1.250"),
	])
	func formatting(identifier: String, expected: String) {
		let language = Language(identifier: identifier, pluralRule: .oneOther)
		let formatted = 1250.formatted(.number.locale(language.locale))

		#expect(formatted == expected)
	}

	@Test("Likely subtags map regional Chinese tags to scripts", arguments: [
		("zh-TW", "Hant"),
		("zh-HK", "Hant"),
		("zh-CN", "Hans"),
		("zh", "Hans"),
	])
	func likelyScript(identifier: String, script: String) {
		let maximal = Locale.Language(identifier: Locale.Language(identifier: identifier).maximalIdentifier)

		#expect(maximal.script?.identifier == script)
	}

	@Test("Regional tags keep their language", arguments: [
		("de-AT", "de"),
		("de-CH", "de"),
		("en-AU", "en"),
	])
	func languageCode(identifier: String, languageCode: String) {
		let language = Locale.Language(identifier: identifier)

		#expect(language.languageCode?.identifier == languageCode)
	}
}
