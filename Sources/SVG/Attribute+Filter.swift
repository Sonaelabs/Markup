//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

extension SVG.Trait {
	public protocol Blur {}
	public protocol FilterInput {}
	public protocol FilterInputs {}
	public protocol FilterOffset {}
	public protocol FilterResult {}
	public protocol Flood {}
}

// MARK: -

extension SVG.FeDropShadow: SVG.Trait.Blur {}
extension SVG.FeGaussianBlur: SVG.Trait.Blur {}

extension Attribute where Tag: SVG.Trait.Blur {

	/// Creates a `stdDeviation` attribute. A higher number blurs more.
	@inlinable public static func stdDeviation(_ deviation: consuming SVG.Number) -> Self {
		.init(name: "stdDeviation", value: deviation)
	}

	/// Creates a `stdDeviation` attribute that blurs horizontally and vertically by different amounts.
	@inlinable public static func stdDeviation(_ x: consuming SVG.Number, _ y: consuming SVG.Number) -> Self {
		.init(name: "stdDeviation", value: "\(x.rawValue) \(y.rawValue)")
	}
}

// MARK: -

extension SVG.FeBlend: SVG.Trait.FilterInput {}
extension SVG.FeColorMatrix: SVG.Trait.FilterInput {}
extension SVG.FeComposite: SVG.Trait.FilterInput {}
extension SVG.FeDropShadow: SVG.Trait.FilterInput {}
extension SVG.FeGaussianBlur: SVG.Trait.FilterInput {}
extension SVG.FeMergeNode: SVG.Trait.FilterInput {}
extension SVG.FeOffset: SVG.Trait.FilterInput {}

extension Attribute where Tag: SVG.Trait.FilterInput {

	/// Creates an `in` attribute.
	@inlinable public static func `in`(_ input: consuming SVG.FilterInput) -> Self {
		.init(name: "in", value: input)
	}
}

// MARK: -

extension SVG.FeBlend: SVG.Trait.FilterInputs {}
extension SVG.FeComposite: SVG.Trait.FilterInputs {}

extension Attribute where Tag: SVG.Trait.FilterInputs {

	/// Creates an `in2` attribute with the second input.
	@inlinable public static func in2(_ input: consuming SVG.FilterInput) -> Self {
		.init(name: "in2", value: input)
	}
}

// MARK: -

extension SVG.FeDropShadow: SVG.Trait.FilterOffset {}
extension SVG.FeOffset: SVG.Trait.FilterOffset {}

extension Attribute where Tag: SVG.Trait.FilterOffset {

	/// Creates a `dx` attribute.
	@inlinable public static func dx(_ dx: consuming SVG.Number) -> Self {
		.init(name: "dx", value: dx)
	}

	/// Creates a `dy` attribute.
	@inlinable public static func dy(_ dy: consuming SVG.Number) -> Self {
		.init(name: "dy", value: dy)
	}
}

// MARK: -

extension SVG.FeBlend: SVG.Trait.FilterResult {}
extension SVG.FeColorMatrix: SVG.Trait.FilterResult {}
extension SVG.FeComposite: SVG.Trait.FilterResult {}
extension SVG.FeDropShadow: SVG.Trait.FilterResult {}
extension SVG.FeFlood: SVG.Trait.FilterResult {}
extension SVG.FeGaussianBlur: SVG.Trait.FilterResult {}
extension SVG.FeMerge: SVG.Trait.FilterResult {}
extension SVG.FeOffset: SVG.Trait.FilterResult {}

extension Attribute where Tag: SVG.Trait.FilterResult {

	/// Creates a `result` attribute. Later steps refer to the name with `in` and `in2`.
	@inlinable public static func result(_ name: consuming String) -> Self {
		.init(name: "result", value: name)
	}
}

// MARK: -

extension SVG.FeDropShadow: SVG.Trait.Flood {}
extension SVG.FeFlood: SVG.Trait.Flood {}

extension Attribute where Tag: SVG.Trait.Flood {

	/// Creates a `flood-color` attribute.
	@inlinable public static func flood(color: consuming SVG.Paint) -> Self {
		.init(name: "flood-color", value: color)
	}

	/// Creates a `flood-opacity` attribute.
	@inlinable public static func flood(opacity: consuming SVG.Opacity) -> Self {
		.init(name: "flood-opacity", value: opacity)
	}
}

// MARK: -

extension Attribute where Tag == SVG.FeBlend {

	/// Creates a `mode` attribute.
	@inlinable public static func mode(_ mode: consuming SVG.BlendMode) -> Self {
		.init(name: "mode", value: mode)
	}
}

// MARK: -

extension Attribute where Tag == SVG.FeColorMatrix {

	/// Creates a `type` attribute.
	@inlinable public static func type(_ type: consuming SVG.ColorMatrixType) -> Self {
		.init(name: "type", value: type)
	}

	/// Creates a `values` attribute. The `type` sets how many numbers it needs.
	@inlinable public static func values(_ values: SVG.Number...) -> Self {
		.init(name: "values", values: values, separator: " ")
	}
}

// MARK: -

extension Attribute where Tag == SVG.FeComposite {

	/// Creates an `operator` attribute.
	@inlinable public static func `operator`(_ value: consuming SVG.CompositeOperator) -> Self {
		.init(name: "operator", value: value)
	}
}
