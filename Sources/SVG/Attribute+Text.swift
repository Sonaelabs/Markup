//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

extension SVG.Trait {
	public protocol TextContent {}
	public protocol TextOffset {}
}

// MARK: -

extension SVG.Text: SVG.Trait.TextContent {}
extension SVG.TextPath: SVG.Trait.TextContent {}
extension SVG.Tspan: SVG.Trait.TextContent {}

extension Attribute where Tag: SVG.Trait.TextContent {

	/// Creates a `text-anchor` attribute.
	@inlinable public static func textAnchor(_ anchor: consuming SVG.TextAnchor) -> Self {
		.init(name: "text-anchor", value: anchor)
	}

	/// Creates a `dominant-baseline` attribute.
	@inlinable public static func dominantBaseline(_ baseline: consuming SVG.DominantBaseline) -> Self {
		.init(name: "dominant-baseline", value: baseline)
	}

	/// Creates a `textLength` attribute. The text is fitted to this width.
	@inlinable public static func textLength(_ textLength: consuming SVG.Number) -> Self {
		.init(name: "textLength", value: textLength)
	}

	/// Creates a `textLength` attribute. The text is fitted to this width.
	@inlinable public static func textLength(_ textLength: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "textLength", value: textLength.rawValue + unit.rawValue)
	}

	/// Creates a `textLength` attribute. The text is fitted to this width.
	@inlinable public static func textLength(_ textLength: consuming SVG.Percentage) -> Self {
		.init(name: "textLength", value: textLength)
	}

	/// Creates a `lengthAdjust` attribute. It only has an effect together with `textLength`.
	@inlinable public static func lengthAdjust(_ adjust: consuming SVG.LengthAdjust) -> Self {
		.init(name: "lengthAdjust", value: adjust)
	}
}

// MARK: -

extension SVG.Text: SVG.Trait.TextOffset {}
extension SVG.Tspan: SVG.Trait.TextOffset {}

extension Attribute where Tag: SVG.Trait.TextOffset {

	/// Creates a `dx` attribute. It moves the text horizontally, relative to its position.
	@inlinable public static func dx(_ dx: consuming SVG.Number) -> Self {
		.init(name: "dx", value: dx)
	}

	/// Creates a `dx` attribute. It moves the text horizontally, relative to its position.
	@inlinable public static func dx(_ dx: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "dx", value: dx.rawValue + unit.rawValue)
	}

	/// Creates a `dx` attribute. It moves the text horizontally, relative to its position.
	@inlinable public static func dx(_ dx: consuming SVG.Percentage) -> Self {
		.init(name: "dx", value: dx)
	}

	/// Creates a `dy` attribute. It moves the text vertically, relative to its position.
	@inlinable public static func dy(_ dy: consuming SVG.Number) -> Self {
		.init(name: "dy", value: dy)
	}

	/// Creates a `dy` attribute. It moves the text vertically, relative to its position.
	@inlinable public static func dy(_ dy: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "dy", value: dy.rawValue + unit.rawValue)
	}

	/// Creates a `dy` attribute. It moves the text vertically, relative to its position.
	@inlinable public static func dy(_ dy: consuming SVG.Percentage) -> Self {
		.init(name: "dy", value: dy)
	}
}
