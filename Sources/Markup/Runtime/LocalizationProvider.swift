//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

/// A provider that resolves localized text.
public protocol LocalizationProvider: Sendable {

	/// Resolves localized text to a renderable string.
	///
	/// - Parameter text: The key and arguments to be localized.
	/// - Returns: The localized string.
	func resolve(_ text: consuming LocalizedText) -> String
}
