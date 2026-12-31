//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies what a sandboxed `<iframe>` is allowed to do again.
	public enum Sandbox: String, Sendable {

		/// Allows downloading files
		case downloads = "allow-downloads"

		/// Allows submitting forms
		case forms = "allow-forms"

		/// Allows opening modal windows, e.g. with `alert()` or `print()`
		case modals = "allow-modals"

		/// Allows locking the screen orientation
		case orientationLock = "allow-orientation-lock"

		/// Allows locking the pointer
		case pointerLock = "allow-pointer-lock"

		/// Allows opening popups, e.g. with `target="_blank"`
		case popups = "allow-popups"

		/// Allows popups to open without inheriting the sandbox
		case popupsToEscapeSandbox = "allow-popups-to-escape-sandbox"

		/// Allows starting a presentation session
		case presentation = "allow-presentation"

		/// Allows the content to keep its own origin
		case sameOrigin = "allow-same-origin"

		/// Allows running scripts
		case scripts = "allow-scripts"

		/// Allows navigating the top-level page
		case topNavigation = "allow-top-navigation"

		/// Allows navigating the top-level page, but only after a user interaction
		case topNavigationByUserActivation = "allow-top-navigation-by-user-activation"

		/// Allows navigating to non-HTTP protocols, e.g. `mailto:`
		case topNavigationToCustomProtocols = "allow-top-navigation-to-custom-protocols"
	}
}
