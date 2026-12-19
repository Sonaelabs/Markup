//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

/// Expects the node to render exactly the given HTML.
func expect(_ html: some HTML.Node, _ result: String, localizations provider: (any LocalizationProvider)? = nil, sourceLocation: SourceLocation = #_sourceLocation) {
	#expect(html.write(localizations: provider) == result, sourceLocation: sourceLocation)
}
