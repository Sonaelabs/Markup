//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

/// A catalog value split into literal text and placeholders, parsed once at load time.
///
/// Supported syntax (anything else is rejected):
///
/// | Syntax       | Meaning                                                      |
/// |--------------|--------------------------------------------------------------|
/// | `%@`         | A string, inserted as is                                     |
/// | `%lld`       | An integer, formatted per locale; drives plural selection    |
/// | `%n$@`       | Positional string (1-based)                                  |
/// | `%n$lld`     | Positional integer (1-based)                                 |
/// | `%%`         | A literal `%`                                                |
/// | `%#@name@`   | A named substitution, also positional: `%n$#@name@`          |
/// | `%arg`       | The substituted integer inside a substitution variant        |
///
/// Numbers that don't drive plurals, dates, currency and lists are formatted
/// by the caller and passed as strings.
struct Template: Decodable, Hashable, Sendable {

	private enum CodingKeys: String, CodingKey {
		case value
	}

	let segments: [Segment]

	init(from decoder: any Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		let text = try container.decode(String.self, forKey: .value)
		let characters = Array(text)
		var segments: [Segment] = []
		var literal = ""
		var index = 0

		/// A decoding error at `value`, naming the template.
		func corrupted(_ reason: String) -> DecodingError {
			DecodingError.dataCorruptedError(
				forKey: .value,
				in: container,
				debugDescription: "\(reason) in template '\(text)'"
			)
		}

		func flushLiteral() {
			if !literal.isEmpty {
				segments.append(.literal(literal))
				literal = ""
			}
		}

		while index < characters.count {
			let character = characters[index]

			guard character == "%" else {
				literal.append(character)
				index += 1
				continue
			}

			let start = index
			index += 1

			// %% → literal percent sign
			if Self.matches("%", in: characters, at: index) {
				literal.append("%")
				index += 1
				continue
			}

			// %arg → the substituted integer
			if Self.matches("arg", in: characters, at: index) {
				flushLiteral()
				segments.append(.argument)
				index += 3
				continue
			}

			// Optional position: %n$…
			var position: Int? = nil
			let digitsStart = index
			let digits = Self.readNumber(characters, &index)
			if let digits, Self.matches("$", in: characters, at: index) {
				guard digits > 0 else {
					throw corrupted("Malformed placeholder at offset \(start)")
				}
				position = digits
				index += 1
			} else {
				index = digitsStart
			}

			// %@
			if Self.matches("@", in: characters, at: index) {
				flushLiteral()
				segments.append(.string(position: position))
				index += 1
				continue
			}

			// %lld
			if Self.matches("lld", in: characters, at: index) {
				flushLiteral()
				segments.append(.integer(position: position))
				index += 3
				continue
			}

			// %#@name@
			if Self.matches("#@", in: characters, at: index) {
				index += 2
				let nameStart = index
				while index < characters.count, characters[index] != "@" {
					index += 1
				}
				guard index < characters.count, index > nameStart else {
					throw corrupted("Unterminated substitution at offset \(start)")
				}
				let name = String(characters[nameStart..<index])
				index += 1

				flushLiteral()
				segments.append(.substitution(name: name, position: position))
				continue
			}

			throw corrupted("Malformed placeholder at offset \(start)")
		}

		flushLiteral()

		// Positional and sequential arguments can't be mixed: `%1$@ and %@` is ambiguous.
		var positions: [Int?] = []
		for segment in segments {
			switch segment {
				case .string(let position), .integer(let position), .substitution(_, let position):
					positions.append(position)
				case .literal, .argument:
					break
			}
		}
		let positionalCount = positions.count { $0 != nil }
		guard positionalCount == 0 || positionalCount == positions.count else {
			throw corrupted("Positional and sequential placeholders can't be mixed")
		}

		self.segments = segments
	}

	/// Whether `characters` contains `token` starting at `index`.
	private static func matches(_ token: String, in characters: [Character], at index: Int) -> Bool {
		characters[index...].starts(with: token)
	}

	/// Reads ASCII digits, advancing `index`; `nil` if there are none.
	private static func readNumber(_ characters: [Character], _ index: inout Int) -> Int? {
		var value: Int? = nil
		while index < characters.count, characters[index].isASCII, let digit = characters[index].wholeNumberValue {
			value = (value ?? 0) * 10 + digit
			index += 1
		}
		return value
	}
}

// MARK: -

extension Template {

	enum Segment: Hashable, Sendable {

		/// Literal text; `%%` is already unescaped to `%`.
		case literal(String)

		/// `%@` or `%n$@`: a string, inserted as is.
		case string(position: Int?)

		/// `%lld` or `%n$lld`: an integer, formatted per locale and usable for plural selection.
		case integer(position: Int?)

		/// `%#@name@` or `%n$#@name@`: a named substitution.
		case substitution(name: String, position: Int?)

		/// `%arg`: the substituted integer inside a substitution variant.
		case argument
	}
}
