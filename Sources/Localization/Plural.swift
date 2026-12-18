//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

/// A CLDR plural category.
public enum Plural: String, CaseIterable, Decodable, CodingKeyRepresentable, Sendable {
	case zero
	case one
	case two
	case few
	case many
	case other
}

// MARK: -

extension Plural {

	/// Selects the plural category for an integer.
	public struct Rule: Sendable {

		private let select: @Sendable (Int) -> Plural

		public init(_ select: @escaping @Sendable (Int) -> Plural) {
			self.select = select
		}

		/// CLDR rules use the absolute value: -1 selects like 1.
		public func category(for count: Int) -> Plural {
			let magnitude = Int(clamping: count.magnitude)
			return select(magnitude)
		}
	}
}

// MARK: -

extension Plural.Rule {

	/// English, German, Dutch, Swedish, Italian…
	public static let oneOther = Self { $0 == 1 ? .one : .other }

	/// Japanese, Chinese, Korean…
	public static let onlyOther = Self { _ in .other }
}
