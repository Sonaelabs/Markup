//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension OpenGraph {

	/// A type representing the word before the title of a page in a sentence.
	public enum Determiner: String, Sendable {

		/// The word "a".
		case a

		/// The word "an".
		case an

		/// The word "the".
		case the

		/// No word. The default.
		case none = ""

		/// Lets the consumer choose between "a" and "an".
		case auto
	}
}
