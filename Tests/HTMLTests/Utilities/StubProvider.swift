//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML

/// Looks up `key` and replaces each `%@` with the next argument, in order.
struct StubProvider: LocalizationProvider {

	let strings: [String: String]

	func resolve(_ text: consuming LocalizedText) -> String {
		var result = strings[text.key] ?? text.key

		for argument in text.arguments {
			guard let range = result.firstRange(of: "%@") else { break }

			let replacement = switch argument {
				case .string(let value): value
				case .integer(let value): String(value)
			}
			result.replaceSubrange(range, with: replacement)
		}
		return result
	}
}
