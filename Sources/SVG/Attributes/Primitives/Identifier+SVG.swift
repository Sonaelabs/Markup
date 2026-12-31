//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML

extension HTML.Identifier {

	/// Formats the ID as a reference to the element, `url(#id)`.
	@usableFromInline var reference: String {
		"url(#\(rawValue))"
	}
}
