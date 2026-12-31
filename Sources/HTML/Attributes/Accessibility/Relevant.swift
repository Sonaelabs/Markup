//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension ARIA {

	/// A type representing the kind of changes that are announced in a live region.
	public enum Relevant: String, Sendable {

		/// Specifies that added elements are announced.
		case additions

		/// Specifies that removed elements are announced.
		case removals

		/// Specifies that changes to the text are announced.
		case text

		/// Specifies that all changes are announced, like `additions`, `removals` and `text` together.
		case all
	}
}
