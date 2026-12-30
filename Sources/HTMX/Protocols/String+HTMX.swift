//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension String {

	/// Quotes a modifier value, if htmx would otherwise only read its first part.
	///
	/// htmx has no escaping inside quotes. A value that contains both quote types is wrapped in `<…/>` instead.
	@usableFromInline var quotedModifierValue: String {
		guard contains(where: { $0.isWhitespace || $0 == "," }) else { return self }
		guard contains("'") else { return "'\(self)'" }
		guard contains("\"") else { return "\"\(self)\"" }
		return "<\(self)/>"
	}
}
