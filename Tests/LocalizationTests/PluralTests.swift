//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Localization
import Testing

struct PluralTests {

	@Test("one/other: only 1 is singular", arguments: [
		(0, Plural.other),
		(1, .one),
		(2, .other),
		(21, .other),
		(1_000, .other),
	])
	func oneOther(count: Int, expected: Plural) {
		#expect(Plural.Rule.oneOther.category(for: count) == expected)
	}

	@Test("Only other", arguments: [0, 1, 2, 100])
	func onlyOther(count: Int) {
		#expect(Plural.Rule.onlyOther.category(for: count) == .other)
	}

	@Test("Negative counts select like their absolute value")
	func negative() {
		#expect(Plural.Rule.oneOther.category(for: -1) == .one)
		#expect(Plural.Rule.oneOther.category(for: -2) == .other)
	}

	@Test("Int.min doesn't crash")
	func minimum() {
		#expect(Plural.Rule.oneOther.category(for: .min) == .other)
	}

	@Test("Custom rules: Polish", arguments: [
		(1, Plural.one),
		(2, .few),
		(4, .few),
		(5, .many),
		(12, .many),
		(14, .many),
		(22, .few),
		(0, .many),
	])
	func polish(count: Int, expected: Plural) {
		let rule = Plural.Rule { n in
			if n == 1 { return .one }
			if (2...4).contains(n % 10), !(12...14).contains(n % 100) { return .few }
			return .many
		}

		#expect(rule.category(for: count) == expected)
	}
}
