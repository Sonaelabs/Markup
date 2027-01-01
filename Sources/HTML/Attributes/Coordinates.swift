//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies the coordinates of an area in an image map, in CSS pixels from the top left corner of the image.
	///
	/// Use the coordinates that match the `shape` of the area. An area with the shape `default` has none.
	public struct Coordinates: Equatable, Sendable {

		/// The formatted value, e.g. `0,0,82,126`.
		@usableFromInline let value: String

		@usableFromInline init(_ numbers: [Int]) {
			self.value = numbers.map(String.init).joined(separator: ",")
		}
	}
}

// MARK: -

extension HTML.Coordinates {

	/// The coordinates for the shape `rect`.
	///
	/// In debug builds, an assertion checks that `left` is less than `right`, and `top` less than `bottom`.
	public static func rect(left: Int, top: Int, right: Int, bottom: Int) -> Self {
		assert(left < right, "The left edge of a rectangle must be less than the right edge: \(left), \(right)")
		assert(top < bottom, "The top edge of a rectangle must be less than the bottom edge: \(top), \(bottom)")
		return .init([left, top, right, bottom])
	}

	/// The coordinates for the shape `circle`, where `x` and `y` are its center.
	///
	/// In debug builds, an assertion checks that the radius is not negative.
	public static func circle(x: Int, y: Int, radius: Int) -> Self {
		assert(radius >= 0, "The radius of a circle must not be negative: \(radius)")
		return .init([x, y, radius])
	}

	/// The coordinates for the shape `poly`, with one point for each corner.
	///
	/// In debug builds, an assertion checks that there are at least three points.
	public static func poly(_ points: [(x: Int, y: Int)]) -> Self {
		assert(points.count >= 3, "A polygon must have at least three points: \(points.count)")
		return .init(points.flatMap { [$0.x, $0.y] })
	}

	/// The coordinates for the shape `poly`, with one point for each corner.
	///
	/// In debug builds, an assertion checks that there are at least three points.
	public static func poly(_ points: (x: Int, y: Int)...) -> Self {
		.poly(points)
	}
}
