//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML
public import Markup

extension SVG.Trait {
	public protocol Center {}
	public protocol Corner {}
	public protocol Effect {}
	public protocol Fill {}
	public protocol Gradient {}
	public protocol Href {}
	public protocol Linear {}
	public protocol Marker {}
	public protocol Opacity {}
	public protocol Origin {}
	public protocol Points {}
	public protocol Radius {}
	public protocol Size {}
	public protocol Stroke {}
	public protocol Transform {}
	public protocol ViewBox {}
}

// MARK: -

extension SVG.Circle: SVG.Trait.Center {}
extension SVG.Ellipse: SVG.Trait.Center {}
extension SVG.RadialGradient: SVG.Trait.Center {}

extension Attribute where Tag: SVG.Trait.Center {

	/// Creates a `cx` attribute.
	@inlinable public static func cx(_ cx: consuming SVG.Number) -> Self {
		.init(name: "cx", value: cx)
	}

	/// Creates a `cy` attribute.
	@inlinable public static func cy(_ cy: consuming SVG.Number) -> Self {
		.init(name: "cy", value: cy)
	}

	/// Creates a `cx` attribute.
	@inlinable public static func cx(_ cx: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "cx", value: cx.rawValue + unit.rawValue)
	}

	/// Creates a `cy` attribute.
	@inlinable public static func cy(_ cy: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "cy", value: cy.rawValue + unit.rawValue)
	}

	/// Creates a `cx` attribute.
	@inlinable public static func cx(_ cx: consuming SVG.Percentage) -> Self {
		.init(name: "cx", value: cx)
	}

	/// Creates a `cy` attribute.
	@inlinable public static func cy(_ cy: consuming SVG.Percentage) -> Self {
		.init(name: "cy", value: cy)
	}
}

// MARK: -

extension SVG.Ellipse: SVG.Trait.Corner {}
extension SVG.Rect: SVG.Trait.Corner {}

extension Attribute where Tag: SVG.Trait.Corner {

	/// Creates a `rx` attribute.
	@inlinable public static func rx(_ rx: consuming SVG.Number) -> Self {
		.init(name: "rx", value: rx)
	}

	/// Creates a `ry` attribute.
	@inlinable public static func ry(_ ry: consuming SVG.Number) -> Self {
		.init(name: "ry", value: ry)
	}

	/// Creates a `rx` attribute.
	@inlinable public static func rx(_ rx: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "rx", value: rx.rawValue + unit.rawValue)
	}

	/// Creates a `ry` attribute.
	@inlinable public static func ry(_ ry: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "ry", value: ry.rawValue + unit.rawValue)
	}

	/// Creates a `rx` attribute.
	@inlinable public static func rx(_ rx: consuming SVG.Percentage) -> Self {
		.init(name: "rx", value: rx)
	}

	/// Creates a `ry` attribute.
	@inlinable public static func ry(_ ry: consuming SVG.Percentage) -> Self {
		.init(name: "ry", value: ry)
	}
}

// MARK: -

extension SVG: SVG.Trait.Effect {}
extension SVG.A: SVG.Trait.Effect {}
extension SVG.Circle: SVG.Trait.Effect {}
extension SVG.Ellipse: SVG.Trait.Effect {}
extension SVG.ForeignObject: SVG.Trait.Effect {}
extension SVG.G: SVG.Trait.Effect {}
extension SVG.Image: SVG.Trait.Effect {}
extension SVG.Line: SVG.Trait.Effect {}
extension SVG.Path: SVG.Trait.Effect {}
extension SVG.Polygon: SVG.Trait.Effect {}
extension SVG.Polyline: SVG.Trait.Effect {}
extension SVG.Rect: SVG.Trait.Effect {}
extension SVG.Switch: SVG.Trait.Effect {}
extension SVG.Text: SVG.Trait.Effect {}
extension SVG.Use: SVG.Trait.Effect {}

extension Attribute where Tag: SVG.Trait.Effect {

	/// Creates a `clip-path` attribute that refers to the `clipPath` element with the given ID.
	@inlinable public static func clipPath(_ id: consuming HTML.Identifier) -> Self {
		.init(name: "clip-path", value: id.reference)
	}

	/// Creates a `mask` attribute that refers to the `mask` element with the given ID.
	@inlinable public static func mask(_ id: consuming HTML.Identifier) -> Self {
		.init(name: "mask", value: id.reference)
	}

	/// Creates a `filter` attribute that refers to the `filter` element with the given ID.
	@inlinable public static func filter(_ id: consuming HTML.Identifier) -> Self {
		.init(name: "filter", value: id.reference)
	}
}

// MARK: -

extension SVG: SVG.Trait.Fill {}
extension SVG.Circle: SVG.Trait.Fill {}
extension SVG.Ellipse: SVG.Trait.Fill {}
extension SVG.Path: SVG.Trait.Fill {}
extension SVG.Polygon: SVG.Trait.Fill {}
extension SVG.Polyline: SVG.Trait.Fill {}
extension SVG.Rect: SVG.Trait.Fill {}
extension SVG.Text: SVG.Trait.Fill {}
extension SVG.TextPath: SVG.Trait.Fill {}
extension SVG.Tspan: SVG.Trait.Fill {}

extension Attribute where Tag: SVG.Trait.Fill {

	/// Creates a `fill` attribute.
	@inlinable public static func fill(_ fill: consuming SVG.Paint) -> Self {
		.init(name: "fill", value: fill)
	}

	/// Creates a `fill-opacity` attribute.
	@inlinable public static func fill(opacity: consuming SVG.Opacity) -> Self {
		.init(name: "fill-opacity", value: opacity)
	}

	/// Creates a `fill-rule` attribute.
	@inlinable public static func fill(rule: consuming SVG.FillRule) -> Self {
		.init(name: "fill-rule", value: rule)
	}
}

// MARK: -

extension SVG.LinearGradient: SVG.Trait.Gradient {}
extension SVG.RadialGradient: SVG.Trait.Gradient {}

extension Attribute where Tag: SVG.Trait.Gradient {

	/// Creates a `gradientUnits` attribute.
	@inlinable public static func gradientUnits(_ units: consuming SVG.GradientUnits) -> Self {
		.init(name: "gradientUnits", value: units)
	}

	/// Creates a `gradientTransform` attribute. The order of the transforms changes the result.
	@inlinable public static func gradientTransform(_ transforms: SVG.Transform...) -> Self {
		.init(name: "gradientTransform", values: transforms, separator: " ")
	}

	/// Creates a `spreadMethod` attribute.
	@inlinable public static func spreadMethod(_ method: consuming SVG.SpreadMethod) -> Self {
		.init(name: "spreadMethod", value: method)
	}
}

// MARK: -

extension SVG.Image: SVG.Trait.Href {}
extension SVG.LinearGradient: SVG.Trait.Href {}
extension SVG.Mpath: SVG.Trait.Href {}
extension SVG.Pattern: SVG.Trait.Href {}
extension SVG.RadialGradient: SVG.Trait.Href {}
extension SVG.TextPath: SVG.Trait.Href {}
extension SVG.Use: SVG.Trait.Href {}

extension Attribute where Tag: SVG.Trait.Href {

	/// Creates a `href` attribute.
	@inlinable public static func href(_ url: consuming String) -> Self {
		.init(name: "href", value: url)
	}
}

// MARK: -

extension SVG.Line: SVG.Trait.Linear {}
extension SVG.LinearGradient: SVG.Trait.Linear {}

extension Attribute where Tag: SVG.Trait.Linear {

	/// Creates a `x1` attribute.
	@inlinable public static func x1(_ x1: consuming SVG.Number) -> Self {
		.init(name: "x1", value: x1)
	}

	/// Creates a `y1` attribute.
	@inlinable public static func y1(_ y1: consuming SVG.Number) -> Self {
		.init(name: "y1", value: y1)
	}

	/// Creates a `x1` attribute.
	@inlinable public static func x1(_ x1: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "x1", value: x1.rawValue + unit.rawValue)
	}

	/// Creates a `y1` attribute.
	@inlinable public static func y1(_ y1: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "y1", value: y1.rawValue + unit.rawValue)
	}

	/// Creates a `x1` attribute.
	@inlinable public static func x1(_ x1: consuming SVG.Percentage) -> Self {
		.init(name: "x1", value: x1)
	}

	/// Creates a `y1` attribute.
	@inlinable public static func y1(_ y1: consuming SVG.Percentage) -> Self {
		.init(name: "y1", value: y1)
	}

	/// Creates a `x2` attribute.
	@inlinable public static func x2(_ x2: consuming SVG.Number) -> Self {
		.init(name: "x2", value: x2)
	}

	/// Creates a `y2` attribute.
	@inlinable public static func y2(_ y2: consuming SVG.Number) -> Self {
		.init(name: "y2", value: y2)
	}

	/// Creates a `x2` attribute.
	@inlinable public static func x2(_ x2: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "x2", value: x2.rawValue + unit.rawValue)
	}

	/// Creates a `y2` attribute.
	@inlinable public static func y2(_ y2: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "y2", value: y2.rawValue + unit.rawValue)
	}

	/// Creates a `x2` attribute.
	@inlinable public static func x2(_ x2: consuming SVG.Percentage) -> Self {
		.init(name: "x2", value: x2)
	}

	/// Creates a `y2` attribute.
	@inlinable public static func y2(_ y2: consuming SVG.Percentage) -> Self {
		.init(name: "y2", value: y2)
	}
}

// MARK: -

extension SVG.Line: SVG.Trait.Marker {}
extension SVG.Path: SVG.Trait.Marker {}
extension SVG.Polygon: SVG.Trait.Marker {}
extension SVG.Polyline: SVG.Trait.Marker {}

extension Attribute where Tag: SVG.Trait.Marker {

	/// Creates a `marker-start` attribute that refers to the `marker` element with the given ID.
	@inlinable public static func marker(start id: consuming HTML.Identifier) -> Self {
		.init(name: "marker-start", value: id.reference)
	}

	/// Creates a `marker-mid` attribute that refers to the `marker` element with the given ID.
	@inlinable public static func marker(mid id: consuming HTML.Identifier) -> Self {
		.init(name: "marker-mid", value: id.reference)
	}

	/// Creates a `marker-end` attribute that refers to the `marker` element with the given ID.
	@inlinable public static func marker(end id: consuming HTML.Identifier) -> Self {
		.init(name: "marker-end", value: id.reference)
	}
}

// MARK: -

extension SVG: SVG.Trait.Opacity {}
extension SVG.A: SVG.Trait.Opacity {}
extension SVG.Circle: SVG.Trait.Opacity {}
extension SVG.Ellipse: SVG.Trait.Opacity {}
extension SVG.ForeignObject: SVG.Trait.Opacity {}
extension SVG.G: SVG.Trait.Opacity {}
extension SVG.Image: SVG.Trait.Opacity {}
extension SVG.Line: SVG.Trait.Opacity {}
extension SVG.Marker: SVG.Trait.Opacity {}
extension SVG.Path: SVG.Trait.Opacity {}
extension SVG.Polygon: SVG.Trait.Opacity {}
extension SVG.Polyline: SVG.Trait.Opacity {}
extension SVG.Rect: SVG.Trait.Opacity {}
extension SVG.Switch: SVG.Trait.Opacity {}
extension SVG.Symbol: SVG.Trait.Opacity {}
extension SVG.Text: SVG.Trait.Opacity {}
extension SVG.TextPath: SVG.Trait.Opacity {}
extension SVG.Tspan: SVG.Trait.Opacity {}
extension SVG.Use: SVG.Trait.Opacity {}

extension Attribute where Tag: SVG.Trait.Opacity {

	/// Creates a `opacity` attribute.
	@inlinable public static func opacity(_ opacity: consuming SVG.Opacity) -> Self {
		.init(name: "opacity", value: opacity)
	}
}

// MARK: -

extension SVG: SVG.Trait.Origin {}
extension SVG.Filter: SVG.Trait.Origin {}
extension SVG.ForeignObject: SVG.Trait.Origin {}
extension SVG.Image: SVG.Trait.Origin {}
extension SVG.Mask: SVG.Trait.Origin {}
extension SVG.Pattern: SVG.Trait.Origin {}
extension SVG.Rect: SVG.Trait.Origin {}
extension SVG.Text: SVG.Trait.Origin {}
extension SVG.Tspan: SVG.Trait.Origin {}
extension SVG.Use: SVG.Trait.Origin {}

extension Attribute where Tag: SVG.Trait.Origin {

	/// Creates a `x` attribute.
	@inlinable public static func x(_ x: consuming SVG.Number) -> Self {
		.init(name: "x", value: x)
	}

	/// Creates a `y` attribute.
	@inlinable public static func y(_ y: consuming SVG.Number) -> Self {
		.init(name: "y", value: y)
	}

	/// Creates a `x` attribute.
	@inlinable public static func x(_ x: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "x", value: x.rawValue + unit.rawValue)
	}

	/// Creates a `y` attribute.
	@inlinable public static func y(_ y: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "y", value: y.rawValue + unit.rawValue)
	}

	/// Creates a `x` attribute.
	@inlinable public static func x(_ x: consuming SVG.Percentage) -> Self {
		.init(name: "x", value: x)
	}

	/// Creates a `y` attribute.
	@inlinable public static func y(_ y: consuming SVG.Percentage) -> Self {
		.init(name: "y", value: y)
	}
}

// MARK: -

extension SVG.Polygon: SVG.Trait.Points {}
extension SVG.Polyline: SVG.Trait.Points {}

extension Attribute where Tag: SVG.Trait.Points {

	/// Creates an `points` attribute.
	@inlinable public static func points(_ points: consuming String) -> Self {
		.init(name: "points", value: points)
	}
}

// MARK: -

extension SVG.Circle: SVG.Trait.Radius {}
extension SVG.RadialGradient: SVG.Trait.Radius {}

extension Attribute where Tag: SVG.Trait.Radius {

	/// Creates an `r` attribute.
	@inlinable public static func r(_ r: consuming SVG.Number) -> Self {
		.init(name: "r", value: r)
	}

	/// Creates a `r` attribute.
	@inlinable public static func r(_ r: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "r", value: r.rawValue + unit.rawValue)
	}

	/// Creates an `r` attribute.
	@inlinable public static func r(_ r: consuming SVG.Percentage) -> Self {
		.init(name: "r", value: r)
	}
}

// MARK: -

extension SVG: SVG.Trait.Size {}
extension SVG.Filter: SVG.Trait.Size {}
extension SVG.ForeignObject: SVG.Trait.Size {}
extension SVG.Image: SVG.Trait.Size {}
extension SVG.Mask: SVG.Trait.Size {}
extension SVG.Pattern: SVG.Trait.Size {}
extension SVG.Rect: SVG.Trait.Size {}
extension SVG.Use: SVG.Trait.Size {}

extension Attribute where Tag: SVG.Trait.Size {

	/// Creates a `width` attribute.
	@inlinable public static func width(_ width: consuming SVG.Number) -> Self {
		.init(name: "width", value: width)
	}

	/// Creates a `height` attribute.
	@inlinable public static func height(_ height: consuming SVG.Number) -> Self {
		.init(name: "height", value: height)
	}

	/// Creates a `width` attribute.
	@inlinable public static func width(_ width: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "width", value: width.rawValue + unit.rawValue)
	}

	/// Creates a `height` attribute.
	@inlinable public static func height(_ height: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "height", value: height.rawValue + unit.rawValue)
	}

	/// Creates a `width` attribute.
	@inlinable public static func width(_ width: consuming SVG.Percentage) -> Self {
		.init(name: "width", value: width)
	}

	/// Creates a `height` attribute.
	@inlinable public static func height(_ height: consuming SVG.Percentage) -> Self {
		.init(name: "height", value: height)
	}
}

// MARK: -

extension SVG: SVG.Trait.Stroke {}
extension SVG.Circle: SVG.Trait.Stroke {}
extension SVG.Ellipse: SVG.Trait.Stroke {}
extension SVG.Line: SVG.Trait.Stroke {}
extension SVG.Path: SVG.Trait.Stroke {}
extension SVG.Polygon: SVG.Trait.Stroke {}
extension SVG.Polyline: SVG.Trait.Stroke {}
extension SVG.Rect: SVG.Trait.Stroke {}
extension SVG.Text: SVG.Trait.Stroke {}
extension SVG.TextPath: SVG.Trait.Stroke {}
extension SVG.Tspan: SVG.Trait.Stroke {}

extension Attribute where Tag: SVG.Trait.Stroke {

	/// Creates a `stroke` attribute.
	@inlinable public static func stroke(_ stroke: consuming SVG.Paint) -> Self {
		.init(name: "stroke", value: stroke)
	}

	/// Creates a `stroke-dasharray` attribute.
	@inlinable public static func stroke(dashArray: consuming String) -> Self {
		.init(name: "stroke-dasharray", value: dashArray)
	}

	/// Creates a `stroke-dashoffset` attribute.
	@inlinable public static func stroke(dashOffset: consuming String) -> Self {
		.init(name: "stroke-dashoffset", value: dashOffset)
	}

	/// Creates a `stroke-linecap` attribute.
	@inlinable public static func stroke(lineCap: consuming SVG.LineCap) -> Self {
		.init(name: "stroke-linecap", value: lineCap)
	}

	/// Creates a `stroke-linejoin` attribute.
	@inlinable public static func stroke(lineJoin: consuming SVG.LineJoin) -> Self {
		.init(name: "stroke-linejoin", value: lineJoin)
	}

	/// Creates a `stroke-miterlimit` attribute.
	@inlinable public static func stroke(miterLimit: consuming String) -> Self {
		.init(name: "stroke-miterlimit", value: miterLimit)
	}

	/// Creates a `stroke-opacity` attribute.
	@inlinable public static func stroke(opacity: consuming SVG.Opacity) -> Self {
		.init(name: "stroke-opacity", value: opacity)
	}

	/// Creates a `stroke-width` attribute.
	@inlinable public static func stroke(width: consuming SVG.Number) -> Self {
		.init(name: "stroke-width", value: width)
	}

	/// Creates a `stroke-width` attribute.
	@inlinable public static func stroke(width: consuming SVG.Percentage) -> Self {
		.init(name: "stroke-width", value: width)
	}
}

// MARK: -

extension SVG.A: SVG.Trait.Transform {}
extension SVG.Circle: SVG.Trait.Transform {}
extension SVG.ClipPath: SVG.Trait.Transform {}
extension SVG.Defs: SVG.Trait.Transform {}
extension SVG.Ellipse: SVG.Trait.Transform {}
extension SVG.ForeignObject: SVG.Trait.Transform {}
extension SVG.G: SVG.Trait.Transform {}
extension SVG.Image: SVG.Trait.Transform {}
extension SVG.Line: SVG.Trait.Transform {}
extension SVG.Path: SVG.Trait.Transform {}
extension SVG.Polygon: SVG.Trait.Transform {}
extension SVG.Polyline: SVG.Trait.Transform {}
extension SVG.Rect: SVG.Trait.Transform {}
extension SVG.Switch: SVG.Trait.Transform {}
extension SVG.Text: SVG.Trait.Transform {}
extension SVG.Use: SVG.Trait.Transform {}

extension Attribute where Tag: SVG.Trait.Transform {

	/// Creates a `transform` attribute. The order of the transforms changes the result.
	@inlinable public static func transform(_ transforms: SVG.Transform...) -> Self {
		.init(name: "transform", values: transforms, separator: " ")
	}
}

// MARK: -

extension SVG: SVG.Trait.ViewBox {}
extension SVG.Marker: SVG.Trait.ViewBox {}
extension SVG.Pattern: SVG.Trait.ViewBox {}
extension SVG.Symbol: SVG.Trait.ViewBox {}
extension SVG.View: SVG.Trait.ViewBox {}

extension Attribute where Tag: SVG.Trait.ViewBox {

	/// Creates a `viewBox` attribute.
	@inlinable public static func viewBox(_ x: consuming Int, _ y: consuming Int, _ w: consuming Int, _ h: consuming Int) -> Self {
		.init(name: "viewBox", value: "\(x) \(y) \(w) \(h)")
	}

	/// Creates a `viewBox` attribute with decimals.
	@inlinable public static func viewBox(_ x: consuming Double, _ y: consuming Double, _ w: consuming Double, _ h: consuming Double) -> Self {
		.init(name: "viewBox", value: "\(x.formatted) \(y.formatted) \(w.formatted) \(h.formatted)")
	}
}

// MARK: -

extension Attribute where Tag == SVG {

	/// Creates a `preserveAspectRatio` attribute.
	@inlinable public static func preserveAspectRatio(_ value: consuming String) -> Self {
		.init(name: "preserveAspectRatio", value: value)
	}

	/// Creates an `xmlns` attribute with the SVG namespace, `http://www.w3.org/2000/svg`.
	///
	/// It is only needed in standalone `.svg` files, not for SVG inside of HTML.
	@inlinable public static var xmlns: Self {
		.init(name: "xmlns", value: "http://www.w3.org/2000/svg")
	}

	/// Creates an `xmlns` attribute.
	@inlinable public static func xmlns(_ value: consuming String) -> Self {
		.init(name: "xmlns", value: value)
	}
}

// MARK: -

extension Attribute where Tag == SVG.Path {

	/// Creates an `d` attribute.
	@inlinable public static func d(_ d: consuming String) -> Self {
		.init(name: "d", value: d)
	}
}

// MARK: -

extension Attribute where Tag == SVG.RadialGradient {

	/// Creates an `fx` attribute.
	@inlinable public static func fx(_ fx: consuming SVG.Number) -> Self {
		.init(name: "fx", value: fx)
	}

	/// Creates an `fy` attribute.
	@inlinable public static func fy(_ fy: consuming SVG.Number) -> Self {
		.init(name: "fy", value: fy)
	}

	/// Creates an `fr` attribute.
	@inlinable public static func fr(_ fr: consuming SVG.Number) -> Self {
		.init(name: "fr", value: fr)
	}

	/// Creates an `fx` attribute.
	@inlinable public static func fx(_ fx: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "fx", value: fx.rawValue + unit.rawValue)
	}

	/// Creates an `fy` attribute.
	@inlinable public static func fy(_ fy: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "fy", value: fy.rawValue + unit.rawValue)
	}

	/// Creates an `fr` attribute.
	@inlinable public static func fr(_ fr: consuming SVG.Number, _ unit: consuming SVG.Length) -> Self {
		.init(name: "fr", value: fr.rawValue + unit.rawValue)
	}

	/// Creates an `fx` attribute.
	@inlinable public static func fx(_ fx: consuming SVG.Percentage) -> Self {
		.init(name: "fx", value: fx)
	}

	/// Creates an `fy` attribute.
	@inlinable public static func fy(_ fy: consuming SVG.Percentage) -> Self {
		.init(name: "fy", value: fy)
	}

	/// Creates an `fr` attribute.
	@inlinable public static func fr(_ fr: consuming SVG.Percentage) -> Self {
		.init(name: "fr", value: fr)
	}
}

// MARK: -

extension Attribute where Tag == SVG.Stop {

	/// Creates an `offset` attribute.
	@inlinable public static func offset(_ offset: consuming SVG.Number) -> Self {
		.init(name: "offset", value: offset)
	}

	/// Creates an `offset` attribute.
	@inlinable public static func offset(_ offset: consuming SVG.Percentage) -> Self {
		.init(name: "offset", value: offset)
	}

	/// Creates a `stop-color` attribute.
	@inlinable public static func stop(color: consuming SVG.Paint) -> Self {
		.init(name: "stop-color", value: color)
	}

	/// Creates a `stop-opacity` attribute.
	@inlinable public static func stop(opacity: consuming SVG.Opacity) -> Self {
		.init(name: "stop-opacity", value: opacity)
	}
}
