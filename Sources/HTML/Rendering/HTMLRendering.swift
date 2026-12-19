//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Markup

extension [UInt8]: HTMLBuffer {}

// MARK: -

extension HTMLRenderer where Buffer == [UInt8] {

	/// Creates a renderer backed by an array, reserving the given capacity.
	///
	/// - Parameters:
	///   - localizations: The provider to resolve localized text.
	///   - capacity: The number of bytes to reserve up front.
	@inlinable public init(reservingCapacity capacity: Int, localizations provider: any LocalizationProvider? = nil) {
		var buffer = Buffer()
		buffer.reserveCapacity(capacity)
		self.init(using: buffer, localizations: provider)
	}

	/// Consumes the renderer and decodes the rendered bytes into a string.
	///
	/// - Returns: The rendered html string.
	@inlinable public consuming func read() -> String {
		.init(decoding: finish(), as: UTF8.self)
	}
}

// MARK: -

extension HTML.Node {

	/// Renders the node into an HTML string.
	///
	/// - Parameter localizations: The provider to resolve localized text.
	/// - Returns: The rendered html.
	public consuming func write(localizations provider: any LocalizationProvider? = nil) -> String {
		var buffer = HTMLRenderer(reservingCapacity: 8 * 1024, localizations: provider)
		render(using: &buffer)
		return buffer.read()
	}
}
