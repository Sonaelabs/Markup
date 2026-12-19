//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

/// A language the app supports, defined by the app.
///
/// The library ships no languages. A definition pairs the catalog's language tag
/// with what the library can't get from the catalog: the plural rule.
public struct Language: Sendable {

	/// The language tag used for a strings catalog.
	public let identifier: String

	/// The default formatting locale, derived from `identifier`.
	public let locale: Locale

	/// Selects the plural variant for an integer.
	public let pluralRule: Plural.Rule

	/// - Parameters:
	///   - identifier: The catalog's language tag.
	///   - pluralRule: The language's plural rule.
	public init(identifier: String, pluralRule: Plural.Rule) {
		precondition(!identifier.isEmpty, "A language needs an identifier")
		precondition(!identifier.contains("_"), "Use BCP 47 tags with '-', not '\(identifier)'")

		self.identifier = identifier
		self.locale = Locale(identifier: identifier)
		self.pluralRule = pluralRule
	}
}
