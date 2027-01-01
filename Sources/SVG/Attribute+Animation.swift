//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML
public import Markup

extension SVG.Trait {
	public protocol Animation {}
	public protocol AnimationTarget {}
	public protocol AnimationValues {}
}

// MARK: -

extension SVG.Animate: SVG.Trait.Animation {}
extension SVG.AnimateMotion: SVG.Trait.Animation {}
extension SVG.AnimateTransform: SVG.Trait.Animation {}
extension SVG.Set: SVG.Trait.Animation {}

extension Attribute where Tag: SVG.Trait.Animation {

	/// Creates a `to` attribute with the last value.
	@inlinable public static func to(_ value: consuming SVG.AnimationValue) -> Self {
		.init(name: "to", value: value)
	}

	/// Creates a `dur` attribute with the duration of one run.
	@inlinable public static func dur(_ duration: consuming Duration) -> Self {
		.init(name: "dur", value: duration.cssTime)
	}

	/// Creates a `begin` attribute with the delay after which the animation starts.
	@inlinable public static func begin(_ delay: consuming Duration) -> Self {
		.init(name: "begin", value: delay.cssTime)
	}

	/// Creates a `begin` attribute with an event that starts the animation.
	@inlinable public static func begin(_ value: consuming SVG.AnimationBegin) -> Self {
		.init(name: "begin", value: value)
	}

	/// Creates a `repeatCount` attribute.
	@inlinable public static func repeatCount(_ count: consuming SVG.RepeatCount) -> Self {
		.init(name: "repeatCount", value: count)
	}

	/// Creates a `fill` attribute. Without it, the element returns to its original value.
	@inlinable public static func fill(_ value: consuming SVG.AnimationFill) -> Self {
		.init(name: "fill", value: value)
	}
}

// MARK: -

extension SVG.Animate: SVG.Trait.AnimationTarget {}
extension SVG.AnimateTransform: SVG.Trait.AnimationTarget {}
extension SVG.Set: SVG.Trait.AnimationTarget {}

extension Attribute where Tag: SVG.Trait.AnimationTarget {

	/// Creates an `attributeName` attribute with the name of the attribute to animate.
	@inlinable public static func attributeName(_ name: consuming String) -> Self {
		.init(name: "attributeName", value: name)
	}
}

// MARK: -

extension SVG.Animate: SVG.Trait.AnimationValues {}
extension SVG.AnimateMotion: SVG.Trait.AnimationValues {}
extension SVG.AnimateTransform: SVG.Trait.AnimationValues {}

extension Attribute where Tag: SVG.Trait.AnimationValues {

	/// Creates a `from` attribute with the first value.
	@inlinable public static func from(_ value: consuming SVG.AnimationValue) -> Self {
		.init(name: "from", value: value)
	}

	/// Creates a `values` attribute. The animation runs through the values in order, and ignores `from` and `to`.
	@inlinable public static func values(_ values: SVG.AnimationValue...) -> Self {
		.init(name: "values", values: values, separator: ";")
	}
}

// MARK: -

extension Attribute where Tag == SVG.AnimateTransform {

	/// Creates a `type` attribute.
	@inlinable public static func type(_ type: consuming SVG.AnimationTransform) -> Self {
		.init(name: "type", value: type)
	}
}
