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

	/// Creates a `name:value` option, and quotes the value if needed.
	@usableFromInline static func option(_ name: String, _ value: String) -> String {
		// Without quotes, htmx would read the next option as the value of an empty one.
		let quotedValue = value.isEmpty ? "''" : value.quotedModifierValue
		return "\(name):\(quotedValue)"
	}

	/// The string as a JSON string literal, including the surrounding quotes.
	///
	/// Only escapes for JSON. The renderer escapes the quotes for the attribute.
	@usableFromInline var jsonStringLiteral: String {
		var literal = "\""

		// Not characters: "\r\n" is a single `Character`.
		for scalar in unicodeScalars {
			switch scalar {
				case "\"": literal.append("\\\"")
				case "\\": literal.append("\\\\")
				case "\n": literal.append("\\n")
				case "\r": literal.append("\\r")
				case "\t": literal.append("\\t")
				case ..<" ":
					let digits = String(scalar.value, radix: 16, uppercase: true)
					literal.append(scalar.value < 0x10 ? "\\u000" : "\\u00")
					literal.append(digits)
				default: literal.unicodeScalars.append(scalar)
			}
		}

		literal.append("\"")
		return literal
	}
}
