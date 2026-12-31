//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import HTMX

/// A page with a form that is sent with htmx.
struct BookingForm: Component {

	private let rooms = [
		Room(id: "garden", name: "Garden Room", isAvailable: true),
		Room(id: "attic", name: "Attic <small> & quiet", isAvailable: true),
		Room(id: "cellar", name: "Cellar", isAvailable: false),
	]

	var content: some HTML.Node {
		Doctype()
		html(.lang("en")) {
			head {
				meta(.charset(.utf8))
				meta(.name("viewport"), .content("width=device-width, initial-scale=1"))
				title { "Book a room" }
				link(.rel(.stylesheet), .href("/styles.css"))
				script(.src("/htmx.js"), .defer)
			}
			body {
				main(.id("main")) {
					h1 { "Book a room" }
					form(.action("/bookings"), .method(.post), .hx.post("/bookings?view=form&step=1"), .hx.target("#result"), .hx.swap(.innerHTML.show(.top)), .hx.disable(.find("button"))) {
						fieldset {
							legend { "Your details" }
							label(.for("name")) { "Name" }
							input(.id("name"), .name("name"), .type(.text), .placeholder(#"e.g. Kim "KC" Example"#), .maxLength(80), .required)
							label(.for("email")) { "Email" }
							input(.id("email"), .name("email"), .type(.email), .autocomplete("email"), .aria.described(by: "email-hint"), .required)
							small(.id("email-hint")) { "We'll only use it for this booking." }
						}
						fieldset {
							legend { "Your stay" }
							label(.for("room")) { "Room" }
							select(.id("room"), .name("room"), .hx.get("/rooms/price"), .hx.trigger(.change), .hx.target(.next("output")), .hx.include(.closest("form"))) {
								ForEach(rooms) { room in
									if room.isAvailable {
										option(.value(room.id)) { room.name }
									} else {
										option(.value(room.id), .disabled) { "\(room.name) (booked)" }
									}
								}
							}
							output(.for("room")) { "From €40" }
							label(.for("guests")) { "Guests" }
							input(.id("guests"), .name("guests"), .type(.number), .min(1), .max(4), .value("2"))
							label(.for("notes")) { "Notes" }
							textarea(.id("notes"), .name("notes"), .rows(3)) {}
							label {
								input(.name("breakfast"), .type(.checkbox), .checked)
								"Breakfast"
							}
						}
						button(.type(.submit)) { "Book" }
						button(.type(.button), .hx.delete("/drafts/1"), .hx.vals(["source": "form", "page": 1]), .hx.confirm(#"Discard "Draft 1"?"#)) { "Discard" }
					}
					div(.id("result"), .aria.live(.polite)) {}
				}
			}
		}
	}
}

// MARK: -

private struct Room: Sendable {
	let id: String
	let name: String
	let isAvailable: Bool
}
