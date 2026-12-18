//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension Catalog {

	struct Substitution: Decodable, Sendable {
		typealias Templates = [Plural: Template]

		private enum CodingKeys: String, CodingKey {
			case argNum
			case formatSpecifier
			case variations
		}

		let argNum: Int
		let templates: Templates

		init(from decoder: any Decoder) throws {
			let container = try decoder.container(keyedBy: CodingKeys.self)

			let argNum = try container.decode(Int.self, forKey: .argNum)
			guard argNum > 0 else {
				throw DecodingError.dataCorruptedError(forKey: .argNum, in: container, debugDescription: "Substitution argument numbers start at 1")
			}

			// `%arg` is always an integer, so `lld` is the only supported specifier.
			let formatSpecifier = try container.decode(String.self, forKey: .formatSpecifier)
			guard formatSpecifier == "lld" else {
				throw DecodingError.dataCorruptedError(
					forKey: .formatSpecifier,
					in: container,
					debugDescription: "Unsupported substitution format specifier '\(formatSpecifier)'; only 'lld' is supported"
				)
			}

			let variations = try container.decode(Variations.self, forKey: .variations)
			self.templates = variations.templates
			self.argNum = argNum
		}
	}
}
