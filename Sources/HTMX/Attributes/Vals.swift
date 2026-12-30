//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	public struct Vals: ExpressibleByDictionaryLiteral, Sendable {

		public var rawValue: String = ""

		@inlinable public init(dictionaryLiteral elements: (String, HTMX.JSON)...) {
			let pairs = elements.map { (key: $0.0, value: $0.1) }
			rawValue = HTMX.JSON.object(pairs).encoded
		}
	}
}
