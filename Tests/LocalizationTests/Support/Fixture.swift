//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Foundation
import Testing

enum Fixture {

	static func url(for catalog: String) throws -> URL {
		let url = Bundle.module.url(forResource: catalog, withExtension: "xcstrings", subdirectory: "Resources")
		return try #require(url, "Missing fixture: Resources/\(catalog).xcstrings")
	}

	static func data(for catalog: String) throws -> Data {
		let url = try url(for: catalog)
		return try Data(contentsOf: url)
	}
}
