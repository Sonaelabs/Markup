//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing the input of a filter step.
	///
	/// It is the element itself, or the `result` of an earlier step, e.g. `.in("blur")`.
	public struct FilterInput: RawRepresentable, Sendable {

		public let rawValue: String

		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension SVG.FilterInput {

	/// The element that the filter is applied to.
	public static var sourceGraphic: Self { "SourceGraphic" }

	/// The alpha channel of the element that the filter is applied to.
	public static var sourceAlpha: Self { "SourceAlpha" }

	/// Returns the output of the earlier step with the given `result`.
	public static func result(_ name: String) -> Self {
		.init(rawValue: name)
	}
}

// MARK: -

extension SVG.FilterInput: ExpressibleByStringLiteral {

	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
