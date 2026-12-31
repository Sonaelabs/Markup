//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies which user actions close a dialog.
	public enum ClosedBy: String, Sendable {

		/// The dialog can be closed by clicking outside of it, by a close request such as pressing Esc, or by the page itself.
		case any

		/// The dialog can be closed by a close request such as pressing Esc, or by the page itself.
		case closeRequest = "closerequest"

		/// The dialog can only be closed by the page itself, e.g. with a button.
		case none
	}
}
