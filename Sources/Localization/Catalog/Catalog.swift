//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

/// A struct representing a string catalog file.
struct Catalog: Decodable, Sendable {

	private enum CodingKeys: String, CodingKey {
		case sourceLanguage
		case version
		case strings
	}

	/// A localized entry in a string catalog.
	struct Entry: Decodable, Sendable {
		typealias Localizations = [String: Localization]
		let localizations: Localizations?
	}

	// MARK: -

	static let supportedVersions: Set<String> = ["1.0"]

	let sourceLanguage: String
	let strings: [String: Entry]

	init(from decoder: any Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		let version = try container.decode(String.self, forKey: .version)

		guard Self.supportedVersions.contains(version) else {
			throw DecodingError.dataCorruptedError(
				forKey: .version,
				in: container,
				debugDescription: "Unsupported catalog version '\(version)', supported: \(Self.supportedVersions.sorted())"
			)
		}

		self.sourceLanguage = try container.decode(String.self, forKey: .sourceLanguage)
		self.strings = try container.decode([String: Entry].self, forKey: .strings)
	}
}
