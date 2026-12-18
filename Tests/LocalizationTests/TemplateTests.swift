//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Foundation
@testable import Localization
import Testing

struct TemplateTests {

	/// Decodes `{ "value": text }` like a catalog string unit.
	private func parse(_ text: String) throws -> Template {
		let json = try JSONEncoder().encode(["value": text])
		return try JSONDecoder().decode(Template.self, from: json)
	}

	/// The debug description of the decoding error thrown for `text`, or `nil` if none was thrown.
	private func failure(_ text: String) -> String? {
		do {
			_ = try parse(text)
			return nil
		} catch let DecodingError.dataCorrupted(context) {
			return context.debugDescription
		} catch {
			return "Unexpected error: \(error)"
		}
	}

	// MARK: Supported syntax

	@Test("Parses templates into segments", arguments: [
		("", []),
		("Sign in", [.literal("Sign in")]),
		("Remove %@", [.literal("Remove "), .string(position: nil)]),
		("%lld bookings", [.integer(position: nil), .literal(" bookings")]),
		("%1$@ nach %2$@ verschoben", [.string(position: 1), .literal(" nach "), .string(position: 2), .literal(" verschoben")]),
		("%2$lld of %1$lld", [.integer(position: 2), .literal(" of "), .integer(position: 1)]),
		("%#@sessions@ in %#@rooms@", [.substitution(name: "sessions", position: nil), .literal(" in "), .substitution(name: "rooms", position: nil)]),
		("%1$#@sessions@", [.substitution(name: "sessions", position: 1)]),
		("%arg rooms", [.argument, .literal(" rooms")]),
	] as [(String, [Template.Segment])])
	func parses(text: String, segments: [Template.Segment]) throws {
		let template = try parse(text)

		#expect(template.segments == segments)
	}

	@Test("Unescapes %% and merges it into the surrounding literal")
	func percent() throws {
		let template = try parse("100%% sure")

		#expect(template.segments == [.literal("100% sure")])
	}

	@Test("Keeps non-ASCII text intact")
	func unicode() throws {
		let template = try parse("Größe: ½ Tag – „%@“")

		#expect(template.segments == [.literal("Größe: ½ Tag – „"), .string(position: nil), .literal("“")])
	}

	// MARK: Rejected syntax

	@Test("Rejects unsupported placeholders", arguments: [
		"%",
		"100%",
		"%d",
		"%ld",
		"%i",
		"%.1f",
		"%s",
		"%0$@",
		"%1$",
		"%1$d",
	])
	func rejectsUnsupported(text: String) {
		let message = failure(text)

		#expect(message?.contains("Malformed placeholder") == true, "\(text): \(message ?? "no error")")
	}

	@Test("Rejects unterminated or empty substitutions", arguments: ["%#@open", "%#@@"])
	func rejectsSubstitution(text: String) {
		let message = failure(text)

		#expect(message?.contains("Unterminated substitution at offset 0") == true, "\(text): \(message ?? "no error")")
	}

	@Test("Rejects mixing positional and sequential arguments")
	func rejectsMixed() {
		let message = failure("%1$@ and %@")

		#expect(message?.contains("can't be mixed") == true, "\(message ?? "no error")")
	}

	@Test("Reports the offset of the failing placeholder")
	func offset() {
		let message = failure("Remove %d")

		#expect(message?.contains("offset 7") == true, "\(message ?? "no error")")
	}

	@Test("Names the template in the error")
	func namesTemplate() {
		let message = failure("Remove %d")

		#expect(message?.contains("'Remove %d'") == true, "\(message ?? "no error")")
	}
}
