//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

struct Variations: Decodable {
	private typealias Variants = [Plural: Variant]

	private struct AnyCodingKey: CodingKey {
		let stringValue: String
		let intValue: Int?

		init(stringValue: String) {
			self.stringValue = stringValue
			self.intValue = nil
		}

		init(intValue: Int) {
			self.stringValue = String(intValue)
			self.intValue = intValue
		}
	}

	private enum CodingKeys: String, CodingKey {
		case plural
	}

	private struct Variant: Decodable {
		let stringUnit: Template
	}

	let templates: [Plural: Template]

	init(from decoder: any Decoder) throws {
		// JSONDecoder ignores unknown keys; anything but `plural` (e.g. `device`) must fail instead.
		let allKeysContainer = try decoder.container(keyedBy: AnyCodingKey.self)
		for key in allKeysContainer.allKeys where CodingKeys(stringValue: key.stringValue) == nil {
			throw DecodingError.dataCorruptedError(
				forKey: key,
				in: allKeysContainer,
				debugDescription: "Unsupported variation type '\(key.stringValue)'; server catalogs only support plural variations"
			)
		}

		let container = try decoder.container(keyedBy: CodingKeys.self)
		let variants = try container.decode(Variants.self, forKey: .plural)
		let templates = variants.mapValues(\.stringUnit)

		guard templates[.other] != nil else {
			throw DecodingError.dataCorruptedError(forKey: .plural, in: container, debugDescription: "Plural variations need an 'other' variant")
		}

		self.templates = templates
	}
}
