//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension Catalog {

	/// One key in one language. Exactly one of three shapes.
	enum Localization: Decodable, Sendable {

		/// A single template.
		case plain(Template)

		/// Templates per plural category; `other` is always present.
		case plural([Plural: Template])

		/// A template with `%#@name@` placeholders, each filled from a substitution.
		case substituted(Template, substitutions: [String: Substitution])

		private enum CodingKeys: String, CodingKey {
			case stringUnit
			case variations
			case substitutions
		}

		init(from decoder: any Decoder) throws {
			let container = try decoder.container(keyedBy: CodingKeys.self)
			let template = try container.decodeIfPresent(Template.self, forKey: .stringUnit)
			let variations = try container.decodeIfPresent(Variations.self, forKey: .variations)
			let substitutions = try container.decodeIfPresent([String: Substitution].self, forKey: .substitutions)

			switch (template, variations, substitutions) {
				case let (template?, nil, nil): self = .plain(template)
				case let (nil, variations?, nil): self = .plural(variations.templates)
				case let (template?, nil, substitutions?): self = .substituted(template, substitutions: substitutions)
				default:
					throw DecodingError.dataCorrupted(.init(
						codingPath: decoder.codingPath,
						debugDescription: "A localization needs exactly one of: stringUnit, variations, stringUnit + substitutions"
					))
			}
		}
	}
}
