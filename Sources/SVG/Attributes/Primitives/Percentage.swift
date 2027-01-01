//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension SVG {

	public protocol PercentRepresentable where Self: RawRepresentable<String> {
		init(rawValue: String)
	}

	public struct Percentage: PercentRepresentable, Equatable, Sendable {

		public var rawValue: String

		@inlinable public init(rawValue: String) {

			self.rawValue = if rawValue.hasSuffix("%") {
				rawValue
			} else {
				rawValue + "%"
			}
		}
	}
}

// MARK: -

postfix operator %

public postfix func %<T: SVG.PercentRepresentable>(value: Double) -> T {
	.init(rawValue: "\(value.formatted)%")
}

public postfix func %<T: SVG.PercentRepresentable>(value: Int) -> T {
	.init(rawValue: "\(value)%")
}

// MARK: -

/// Negates a percentage, e.g. `-20%`. Swift applies `%` before `-`.
public prefix func -<T: SVG.PercentRepresentable>(value: T) -> T {
	let negated = value.rawValue.hasPrefix("-") ? String(value.rawValue.dropFirst()) : "-" + value.rawValue
	return .init(rawValue: negated)
}
