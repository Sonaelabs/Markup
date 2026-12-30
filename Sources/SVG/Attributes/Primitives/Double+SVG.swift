//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension Double {

	/// Formats the number for an attribute value. Whole numbers have no `.0`.
	@usableFromInline var formatted: String {
		guard self != 0 else { return "0" } // Also matches `-0.0`.

		let value = String(self)
		return value.hasSuffix(".0") ? String(value.dropLast(2)) : value
	}
}
