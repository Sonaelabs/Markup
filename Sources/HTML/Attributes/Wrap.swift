//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies how the text in a text area is wrapped when submitted in a form.
	public enum Wrap: String, Sendable {

		/// The text is submitted without added line breaks (default when `wrap` is omitted).
		case soft

		/// The text is submitted with line breaks where it wraps. Requires `cols`.
		case hard
	}
}
