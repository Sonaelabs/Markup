//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

extension Sitemap {

	/// A page in a sitemap.
	public struct Page: Component, Sendable {

		@usableFromInline let address: String

		/// Creates a page with the given address.
		///
		/// - Parameter address: The full address, e.g. `https://example.com/en/`.
		@inlinable public init(_ address: consuming String) {
			self.address = address
		}

		@inlinable public var content: some Sitemap.Node {
			url {
				loc { address }
			}
		}
	}
}
