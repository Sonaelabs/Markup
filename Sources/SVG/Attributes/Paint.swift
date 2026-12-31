//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

extension SVG {

	public struct Paint: RawRepresentable, Sendable {

		public let rawValue: String

		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension SVG.Paint {

	public static var none: Self { "none" }
	public static var transparent: Self { "transparent" }
	public static var currentColor: Self { "currentColor" }

	public static var inherit: Self { "inherit" }
	public static var initial: Self { "initial" }
	public static var unset: Self { "unset" }
	public static var revert: Self { "revert" }
	public static var revertLayer: Self { "revert-layer" }

}

// MARK: -

extension SVG.Paint {

	/// Returns paint formatted as `rgb(r g b)`.
	public static func rgb(_ r: Int, _ g: Int, _ b: Int) -> Self {
		.init(rawValue: "rgb(\(r) \(g) \(b))")
	}

	/// Returns paint formatted as `rgb(r% g% b%)`.
	public static func rgb(_ r: SVG.Percentage, _ g: SVG.Percentage, _ b: SVG.Percentage) -> Self {
		.init(rawValue: "rgb(\(r.rawValue) \(g.rawValue) \(b.rawValue))")
	}

	/// Returns paint formatted as `rgb(r g b / a)`.
	public static func rgb(_ r: Int, _ g: Int, _ b: Int, _ a: Double) -> Self {
		.init(rawValue: "rgb(\(r) \(g) \(b) / \(a.formatted))")
	}

	/// Returns paint formatted as `rgb(r g b / a%)`.
	public static func rgb(_ r: Int, _ g: Int, _ b: Int, _ a: SVG.Percentage) -> Self {
		.init(rawValue: "rgb(\(r) \(g) \(b) / \(a.rawValue))")
	}
}

// MARK: -

extension SVG.Paint {

	/// Returns paint that refers to the gradient or pattern with the given ID, formatted as `url(#id)`.
	public static func reference(_ id: HTML.Identifier) -> Self {
		.init(rawValue: id.reference)
	}
}

// MARK: -

extension SVG.Paint: ExpressibleByStringLiteral {
	
	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
