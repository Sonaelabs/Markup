//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies how text input is automatically capitalized by a virtual keyboard.
	public enum Autocapitalize: String, Sendable {

		/// No letters are capitalized
		case none

		/// The first letter of each sentence is capitalized
		case sentences

		/// The first letter of each word is capitalized
		case words

		/// All letters are capitalized
		case characters
	}
}
