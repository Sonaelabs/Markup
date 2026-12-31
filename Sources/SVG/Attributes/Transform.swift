//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	/// A type representing a transform function.
	public struct Transform: RawRepresentable, Sendable {

		public let rawValue: String

		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}
	}
}

// MARK: -

extension SVG.Transform {

	/// Returns a transform formatted as `translate(x)`.
	public static func translate(_ x: Double) -> Self {
		.init(rawValue: "translate(\(x.formatted))")
	}

	/// Returns a transform formatted as `translate(x y)`.
	public static func translate(_ x: Double, _ y: Double) -> Self {
		.init(rawValue: "translate(\(x.formatted) \(y.formatted))")
	}

	/// Returns a transform formatted as `scale(factor)`. It scales both axes.
	public static func scale(_ factor: Double) -> Self {
		.init(rawValue: "scale(\(factor.formatted))")
	}

	/// Returns a transform formatted as `scale(x y)`.
	public static func scale(_ x: Double, _ y: Double) -> Self {
		.init(rawValue: "scale(\(x.formatted) \(y.formatted))")
	}

	/// Returns a transform formatted as `rotate(angle)`. The angle is in degrees.
	public static func rotate(_ angle: Double) -> Self {
		.init(rawValue: "rotate(\(angle.formatted))")
	}

	/// Returns a transform formatted as `rotate(angle x y)`. The angle is in degrees, `x` and `y` are the center.
	public static func rotate(_ angle: Double, around x: Double, _ y: Double) -> Self {
		.init(rawValue: "rotate(\(angle.formatted) \(x.formatted) \(y.formatted))")
	}

	/// Returns a transform formatted as `skewX(angle)`. The angle is in degrees.
	public static func skewX(_ angle: Double) -> Self {
		.init(rawValue: "skewX(\(angle.formatted))")
	}

	/// Returns a transform formatted as `skewY(angle)`. The angle is in degrees.
	public static func skewY(_ angle: Double) -> Self {
		.init(rawValue: "skewY(\(angle.formatted))")
	}

	/// Returns a transform formatted as `matrix(a b c d e f)`.
	public static func matrix(_ a: Double, _ b: Double, _ c: Double, _ d: Double, _ e: Double, _ f: Double) -> Self {
		.init(rawValue: "matrix(\(a.formatted) \(b.formatted) \(c.formatted) \(d.formatted) \(e.formatted) \(f.formatted))")
	}
}

// MARK: -

extension SVG.Transform: ExpressibleByStringLiteral {

	@inlinable public init(stringLiteral value: String) {
		self.init(rawValue: value)
	}
}
