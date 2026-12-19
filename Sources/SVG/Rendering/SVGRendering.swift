//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML

extension SVG.Node {

	/// Renders the node into an HTML string.
	///
	/// - Parameter localizations: The provider to resolve localized text.
	/// - Returns: The rendered html.
	public consuming func draw(localizations provider: any LocalizationProvider? = nil) -> String {
		var buffer = HTMLRenderer(reservingCapacity: 8 * 1024, localizations: provider)
		render(using: &buffer)
		return buffer.read()
	}
}
